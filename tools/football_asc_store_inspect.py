"""Somente leitura: mostra o que já está preenchido na página da App Store do Manager de Futebol.
Credenciais vêm do ambiente (as mesmas de football_asc.py). Não faz nenhuma escrita."""
import base64, json, os, time, urllib.error, urllib.request

import jwt

APP = "6818659764"
key = base64.b64decode(os.environ["APPLE_API_KEY_P8_BASE64"])
token = jwt.encode({"iss": os.environ["APPLE_API_ISSUER_ID"], "aud": "appstoreconnect-v1", "exp": int(time.time()) + 600},
                   key, algorithm="ES256", headers={"kid": os.environ["APPLE_API_KEY_ID"]})


def get(path):
    request = urllib.request.Request("https://api.appstoreconnect.apple.com/v1/" + path, headers={"Authorization": "Bearer " + token})
    try:
        with urllib.request.urlopen(request) as response:
            return json.load(response)
    except urllib.error.HTTPError as error:
        return {"error": error.code, "body": error.read().decode()[:300]}


def show(title, data, fields=None, limit=220):
    print("##", title)
    if "error" in data:
        print("  erro", data["error"], data["body"])
        return
    items = data["data"] if isinstance(data["data"], list) else ([data["data"]] if data["data"] else [])
    if not items:
        print("  (vazio)")
    for item in items:
        attrs = item.get("attributes", {})
        attrs = {k: (v[:limit] + "…" if isinstance(v, str) and len(v) > limit else v) for k, v in attrs.items() if not fields or k in fields}
        print(" ", item["id"], json.dumps(attrs, ensure_ascii=False))


version = get(f"apps/{APP}/appStoreVersions")["data"][0]["id"]
show("versão", get(f"appStoreVersions/{version}"), ["versionString", "appStoreState", "releaseType", "copyright"])
show("build ligado à versão", get(f"appStoreVersions/{version}/build"), ["version", "processingState"])
locs = get(f"appStoreVersions/{version}/appStoreVersionLocalizations")
show("textos da versão", locs, ["locale", "description", "keywords", "whatsNew", "promotionalText", "supportUrl", "marketingUrl"])
for loc in locs.get("data", []):
    sets = get(f"appStoreVersionLocalizations/{loc['id']}/appScreenshotSets")
    show("capturas " + loc["attributes"]["locale"], sets, ["screenshotDisplayType"])
    for item in sets.get("data", []):
        shots = get(f"appScreenshotSets/{item['id']}/appScreenshots")
        print("    ", item["attributes"]["screenshotDisplayType"], "->", len(shots.get("data", [])), "capturas",
              sorted({s["attributes"].get("assetDeliveryState", {}).get("state", "?") for s in shots.get("data", [])}))
show("contato de revisão", get(f"appStoreVersions/{version}/appStoreReviewDetail"),
     ["contactFirstName", "contactLastName", "contactPhone", "contactEmail", "demoAccountRequired", "notes"])
infos = get(f"apps/{APP}/appInfos")
show("appInfo", infos, ["appStoreState", "appStoreAgeRating", "primaryCategory"])
for info in infos.get("data", []):
    show("appInfo textos", get(f"appInfos/{info['id']}/appInfoLocalizations"), ["locale", "name", "subtitle", "privacyPolicyUrl"])
    show("classificação etária", get(f"appInfos/{info['id']}/ageRatingDeclaration"))
    show("categorias", get(f"appInfos/{info['id']}?include=primaryCategory,secondaryCategory"), ["appStoreState"])
show("compras no app", get(f"apps/{APP}/inAppPurchasesV2"), ["name", "productId", "state", "inAppPurchaseType"])
show("preço", get(f"apps/{APP}/appPriceSchedule"))
