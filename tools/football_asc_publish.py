"""Prepara e (só com ordem explicita) grava a pagina da App Store do Manager de Futebol.

Operacoes (campo "operation" de docs/loja/publish-request.json):
  plan         somente leitura: mostra o que seria gravado e o que falta preencher
  metadata     grava textos, URLs, copyright, contato de revisao e liga o build
  screenshots  envia as capturas (redimensiona para os tamanhos aceitos)
  submit       envia a versao para a revisao da Apple (exige a frase de confirmacao)

Nada e gravado sem "apply": true no pedido. Credenciais vem do ambiente.
"""
import base64, hashlib, io, json, os, sys, time, urllib.error, urllib.request

import jwt

APP = "6818659764"
LOCALE = "pt-BR"
API = "https://api.appstoreconnect.apple.com/v1/"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

_key = base64.b64decode(os.environ["APPLE_API_KEY_P8_BASE64"])
_token = jwt.encode({"iss": os.environ["APPLE_API_ISSUER_ID"], "aud": "appstoreconnect-v1", "exp": int(time.time()) + 1100},
                    _key, algorithm="ES256", headers={"kid": os.environ["APPLE_API_KEY_ID"]})


def call(method, path, payload=None):
    url = path if path.startswith("http") else API + path
    data = json.dumps(payload).encode() if payload is not None else None
    request = urllib.request.Request(url, data=data, method=method,
                                     headers={"Authorization": "Bearer " + _token, "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(request) as response:
            body = response.read()
            return json.loads(body) if body else None
    except urllib.error.HTTPError as error:
        raise SystemExit(f"ERRO {error.code} em {method} {path}: {error.read().decode()[:600]}")


def get(path):
    return call("GET", path)


def missing_fields(store):
    need = {"supportUrl": store.get("supportUrl"), "privacyPolicyUrl": store.get("privacyPolicyUrl"),
            "copyright": store.get("copyright")}
    for k in ("firstName", "lastName", "phone", "email"):
        need["review." + k] = (store.get("review") or {}).get(k)
    return [k for k, v in need.items() if not v]


# Tamanhos aceitos: iPhone 6,9" (1320x2868) e iPad 13" (2048x2732).
SHOTS = {
    "iphone": ("APP_IPHONE_67", (1320, 2868)),
    "ipad": ("APP_IPAD_PRO_3GEN_129", (2048, 2732)),
}


def prepared_shots(folder, family):
    from PIL import Image
    name_dir = os.path.join(folder, family)
    out = []
    for name in sorted(os.listdir(name_dir)):
        if not name.endswith(".png"):
            continue
        image = Image.open(os.path.join(name_dir, name)).convert("RGB")
        size = SHOTS[family][1]
        if image.size != size:
            image = image.resize(size, Image.LANCZOS)
        buffer = io.BytesIO()
        image.save(buffer, "PNG")
        out.append((name, buffer.getvalue()))
    return out


def current_state():
    version = get(f"apps/{APP}/appStoreVersions")["data"][0]
    vid = version["id"]
    loc = get(f"appStoreVersions/{vid}/appStoreVersionLocalizations")["data"][0]
    info = get(f"apps/{APP}/appInfos")["data"][0]
    info_loc = get(f"appInfos/{info['id']}/appInfoLocalizations")["data"][0]
    review = get(f"appStoreVersions/{vid}/appStoreReviewDetail")["data"]
    return version, loc, info, info_loc, review


def main():
    request = json.load(open(os.path.join(ROOT, "docs/loja/publish-request.json")))
    operation = request["operation"]
    apply = bool(request.get("apply"))
    store = json.load(open(os.path.join(ROOT, "docs/loja/store.json")))
    version, loc, info, info_loc, review = current_state()
    vid = version["id"]
    print(f"operacao={operation} apply={apply} versao={version['attributes']['versionString']} estado={version['attributes']['appStoreState']}")

    pending = missing_fields(store)
    if pending:
        print("PENDENTE (preencher em docs/loja/store.json):", ", ".join(pending))

    build_number = str(store["build"])
    builds = get(f"builds?filter[app]={APP}&filter[version]={build_number}")["data"]
    valid = [b for b in builds if b["attributes"]["processingState"] == "VALID"]
    print("build", build_number, "->", "VALID" if valid else "NAO ENCONTRADO/VALID")

    if operation == "plan":
        print("textos prontos:", [k for k in ("subtitle", "keywords", "promotionalText", "description", "whatsNew") if store.get(k)])
        print("idade:", "respostas definidas" if store.get("ageRating") else "PENDENTE")
        for family in SHOTS:
            folder = os.path.join(os.environ.get("SHOTS_DIR", ""), family)
            if os.path.isdir(folder):
                print("capturas", family, len([n for n in os.listdir(folder) if n.endswith('.png')]))
        return

    if not apply:
        raise SystemExit("apply=false: nada foi gravado.")

    if operation == "metadata":
        if pending:
            raise SystemExit("Recusado: faltam campos (acima).")
        if not valid:
            raise SystemExit("Recusado: o build nao esta VALID.")
        call("PATCH", f"appStoreVersionLocalizations/{loc['id']}", {"data": {"type": "appStoreVersionLocalizations", "id": loc["id"], "attributes": {
            "description": store["description"], "keywords": store["keywords"], "promotionalText": store["promotionalText"],
            "whatsNew": store["whatsNew"], "supportUrl": store["supportUrl"], "marketingUrl": store.get("marketingUrl")}}})
        call("PATCH", f"appInfoLocalizations/{info_loc['id']}", {"data": {"type": "appInfoLocalizations", "id": info_loc["id"], "attributes": {
            "name": store["name"], "subtitle": store["subtitle"], "privacyPolicyUrl": store["privacyPolicyUrl"]}}})
        rv = store["review"]
        call("PATCH", f"appStoreReviewDetails/{review['id']}", {"data": {"type": "appStoreReviewDetails", "id": review["id"], "attributes": {
            "contactFirstName": rv["firstName"], "contactLastName": rv["lastName"], "contactPhone": rv["phone"],
            "contactEmail": rv["email"], "demoAccountRequired": False, "notes": rv["notes"]}}})
        call("PATCH", f"appStoreVersions/{vid}", {"data": {"type": "appStoreVersions", "id": vid, "attributes": {"copyright": store["copyright"]}}})
        call("PATCH", f"appStoreVersions/{vid}/relationships/build", {"data": {"type": "builds", "id": valid[0]["id"]}})
        print("metadata gravada e build", build_number, "ligado a versao")
        return

    if operation == "screenshots":
        folder = os.environ["SHOTS_DIR"]
        for family, (display, _) in SHOTS.items():
            sets = get(f"appStoreVersionLocalizations/{loc['id']}/appScreenshotSets")["data"]
            current = next((s for s in sets if s["attributes"]["screenshotDisplayType"] == display), None)
            if current is None:
                current = call("POST", "appScreenshotSets", {"data": {"type": "appScreenshotSets", "attributes": {"screenshotDisplayType": display},
                               "relationships": {"appStoreVersionLocalization": {"data": {"type": "appStoreVersionLocalizations", "id": loc["id"]}}}}})["data"]
            if get(f"appScreenshotSets/{current['id']}/appScreenshots")["data"]:
                print(family, "ja tem capturas; pulando para nao duplicar (apague no App Store Connect para trocar)")
                continue
            for name, blob in prepared_shots(folder, family):
                shot = call("POST", "appScreenshots", {"data": {"type": "appScreenshots", "attributes": {"fileName": name, "fileSize": len(blob)},
                            "relationships": {"appScreenshotSet": {"data": {"type": "appScreenshotSets", "id": current["id"]}}}}})["data"]
                for op in shot["attributes"]["uploadOperations"]:
                    chunk = blob[op["offset"]:op["offset"] + op["length"]]
                    headers = {h["name"]: h["value"] for h in op["requestHeaders"]}
                    urllib.request.urlopen(urllib.request.Request(op["url"], data=chunk, method=op["method"], headers=headers))
                call("PATCH", f"appScreenshots/{shot['id']}", {"data": {"type": "appScreenshots", "id": shot["id"],
                     "attributes": {"uploaded": True, "sourceFileChecksum": hashlib.md5(blob).hexdigest()}}})
                print("enviada", family, name)
        return

    if operation == "submit":
        phrase = f"ENVIAR {version['attributes']['versionString']} ({build_number})"
        if request.get("confirm") != phrase:
            raise SystemExit(f"Recusado: confirm precisa ser exatamente '{phrase}'.")
        if pending or not valid:
            raise SystemExit("Recusado: ha campos pendentes ou o build nao esta VALID.")
        submission = call("POST", "reviewSubmissions", {"data": {"type": "reviewSubmissions", "attributes": {"platform": "IOS"},
                          "relationships": {"app": {"data": {"type": "apps", "id": APP}}}}})["data"]
        call("POST", "reviewSubmissionItems", {"data": {"type": "reviewSubmissionItems", "relationships": {
            "reviewSubmission": {"data": {"type": "reviewSubmissions", "id": submission["id"]}},
            "appStoreVersion": {"data": {"type": "appStoreVersions", "id": vid}}}}})
        call("PATCH", f"reviewSubmissions/{submission['id']}", {"data": {"type": "reviewSubmissions", "id": submission["id"], "attributes": {"submitted": True}}})
        print("ENVIADO PARA REVISAO:", submission["id"])
        return

    raise SystemExit("operacao desconhecida: " + operation)


main()
