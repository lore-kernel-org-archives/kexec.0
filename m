Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD716606A31A
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 03:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pjiBgDUD;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=TFvgjcF7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aaSFROjxps2QRrSPaJc0E9sPdun4W0D1xJKgYTcvseQ=; b=pjiBgDUDINskCsQvh/zox2oJxj
	h4hTyaAhhbpmRqoUUU78g63h1xYhakxvPVO782bGQyagZVheq4nGedc66O2DhmlkA9Mdmq43/CtZq
	f0bSDyraLz86G1TFrl6T6xDQzXW2n/cwHxLoCCAxfN7EAp7SSkVHOP50mfUSOsn/5La7XyjyT1kFJ
	c27MqsFmONnGDJ8Bm8yKsvlmLybhIOMHE8AcJdFftUS2cwe7AtguWw42moKiCHtpE7OXXaQpNGkiL
	W3zQmuZWh/zLIjZtIpbMYjLQiAaHv7q3SX1WjcZ/y3vjDOFIY8E8fxAPmxu3Y6m12bDE5lK+Z4pBM
	p9llO0NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgw70-0000000Fx8y-0Jf1;
	Fri, 25 Dec 2026 03:36:58 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgw6w-0000000Fx8a-1d8J
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 03:36:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FNkEOA73KlK20Qdq5HMBfa7Iwk73GZOO4WXxAiRA5vTi35oqZ3uHUi+NftWARauckh52ezTOHjr+7R0AE5/Rd05C9xq28ha3KrzLZSVEDAAYYY+2MWQcchoKR8qPmH7nDNAl8T1UYJX8onhg3vLoXnKxFdSDLlnsVap9gIZb0IYDiJSJm+ppWTluSXBTv0RalHxHlLRhVhbulOZaWbypb6gZQ4Nu2gOlSlEYAa+vRh/SU6HlEvJfqGDGXs8J9ufFgUlemlsGMYYCgzX67KS0KvjrGZGpsTF10AcNZdl9i7r12f8GUkzOn3Pm13BoP56TVQwIVPassWtlLY5Qy1puuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aaSFROjxps2QRrSPaJc0E9sPdun4W0D1xJKgYTcvseQ=;
 b=xUW6XWJyMd49H1yfjfJKBHAR+ES0WG/5JrnlPnE5f1z+1V/YoTK4ZUWeRa0obEz/J6K4ID1tDuO7URZEaiL3jQ1UkRujYhAtem1ZjA5fp495JgoZ2bQG5bwb/NSYkuGJpP0AIL9EZ9wunZ2qimqCWn0OKcj02Q1rd8ekaoY71GFZtCnDbPzO4HQwk1l3jWMQmX0ErotM8cJ+EMl+e5jalBuKNyr8oz8TaSuSwuUIgIAlINjbN8jvES6Au/GF7BxHGAa8SQHm27Qs48EoA/O6C1lwgk3r1X3yXVRCUlY1QbAB6RsHSJ8RpQld0UYC9LjvCgc8ZvbTfI3n2jSDy1bGLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aaSFROjxps2QRrSPaJc0E9sPdun4W0D1xJKgYTcvseQ=;
 b=TFvgjcF79cPNFRmWDW4QauPU13521IJVvHW/TlH23GhazuK7MPyDnYwYK7Mdzg2rUYKNMekqIUt99z2jYkb5rY+imE+tkMb4gAjIgs/akcdt2BW5yJHiooH+k7Oxf8ljnpFn3HZTYTjMZWwD5n2c5ht5tZHX6/9Emvb0S1coQbIVZhqr4+VsZW5ilSh/Zy/oLJy/3/vQyHQ0tq/0WQf1k1H/0Q79lRR9QgL50ElLTPf7h5BbhNo7Ol1aUwhC7QR3eMoj4Tqm2zFs3EkvSCdBG9vbvKGHTo39ZxkQxkpD7cT7YO6gU1VJy2Y840aTtQkOhtKghVnoL3lzGgND+8v5wA==
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 (2603:1096:400:2a7::12) by TYCPR01MB8568.jpnprd01.prod.outlook.com
 (2603:1096:400:138::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 03:36:45 +0000
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe]) by TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 03:36:45 +0000
From: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
To: =?utf-8?B?SEFHSU8gS0FaVUhJVE8o6JCp5bC+44CA5LiA5LuBKQ==?=
	<kazuhito.hagio@nec.com>, Suresh H A <Suresh.HA@bmwtechworks.in>,
	"kexec@lists.infradead.org" <kexec@lists.infradead.org>
Subject: Re: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Topic: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Index: AQHdh89GoNxmpYNKOkO3KZWX4R+sVbdVX+nggBMxQACABKGCgA==
Date: Fri, 25 Dec 2026 03:36:45 +0000
Message-ID: <61b54243-08e2-4a11-84a8-501cf2ffa585@nec.com>
References: <MAXP287MB42402256CA11C2CB09700E87EE552@MAXP287MB4240.INDP287.PROD.OUTLOOK.COM>
 <TYKPR01MB5928951B0CC06CB9A8D085C46384542@TYKPR01MB592895.jpnprd01.prod.outlook.com>
 <TYKPR01MB592895AE952BDAD568D3ED1D648458A@TYKPR01MB592895.jpnprd01.prod.outlook.com>
In-Reply-To: <TYKPR01MB592895AE952BDAD568D3ED1D648458A@TYKPR01MB592895.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYWPR01MB10711:EE_|TYCPR01MB8568:EE_
x-ms-office365-filtering-correlation-id: 8ddc683b-19be-4123-5857-08df62384cb2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|38070700021|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: JHaAw+iKlmLkAzjBOTbpLx0DBX4Ke5SBjREuF0kRhy/ffUcAZxY6wCWxQXQHisDBADzCFbeMFRJRwzcT9FoR6xDP28X9GucbIzpQ843yzLUo09PvFJe3tCPFPDOpz05+xc3EuV7qUqX0IT7OSrJbWd4Pw8KUQJBHf2C6xaK6tSr0Q3NH1Pn0SriiQDC1TW5LOaT6yMkTt9KhDqdsGqSlbjknnnG9y7ePxrnxo5Uge4WMZJ06J96R65Si95N/U4BvzlGcTXPWtdzLp8tdTaSAjcMrdI/wJfGBcrIhjIKIjEFM7zA/3b6k42mNoZdp7zy9yIpd8coKa3JTNNT+kKJw9g/xRN/JGFmT6pxC469A6JZYtQckckDHs7DvUpmGPBGGiMCCaloI3g2TMmdvSe1/JCwsEYbUrDrUB8bL2ZPZpPasGJCE82C6ibkRzodi8p2d3N6j5KP2lMI6omYHyQLdQ0Gaev6QMrpi4nb18h6HeBf7Pi75yLAopNixcKGZPpdqADn6ppz9ee365JlEIDJNN91n/G5KNSftVJfJg3bZYsA7OkjEFum8HEkDoNNBq7rsAr3fyv/cfjHiSSFPCvbjZ5WZ5Ji4JiHx/I/xMqS1n/Vo21yweOymbRkYxMK0aDsp/W73yW2Y7d7xrb9+AoKSmUztpr/rJMT6tbxu4af6SH0IRNyBEiL61jaDPFhBpMifRT9SUQJx4LQ7V1uFv1u5qLpNRTDpVmU3QDLb2LxSQYE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYWPR01MB10711.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(38070700021)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TFJsS0MvdXZudk1nQnQ2WDAweUMvZ3dwcmJGdGliQTV6QW9QRTViZEU4SGVH?=
 =?utf-8?B?WEl6MkZrOGtISWFrbEFnSHpFRDRML24vcGZ0YWVXbHljVDdWcHRiTHJsbWNP?=
 =?utf-8?B?OCt4RTBYZ3daWjhtNEtUZ2xNS1ZXRmdVR1VkV3Yya1J1aUFHNGliNitoaEZy?=
 =?utf-8?B?VnJVdW1PaGVWNVpRVzhwNmM5cTRBeVdzYU4vWU5qSVlCV1E3bWM1c3JBOTNC?=
 =?utf-8?B?R3M2UjdOTkNPbkZmZFBjQXFCQ1A0ODgwUDFOTUVpWHB3d1doYzRUMU9QMHdH?=
 =?utf-8?B?ZVJFVitPQjFqdmxSNFlOc1RRdEpMaGZqSU9FeDhIdkFUM1J5dzlXaXArcGtt?=
 =?utf-8?B?QVBoUVdibzhpazZsa3RTSkFUamV3ZXpiMXVyUXBGZjJwNUlPQ2VYTXJTNjdv?=
 =?utf-8?B?SUl5c3pNYU5uREsyTjd5ZTZSWGtoWUl3SGVrU2R4aUNMWE02ejNrWHY4bXJU?=
 =?utf-8?B?TVpkblBZc1Nza25SQUZNQjB3ckJvNW9JSjFzVzJtSllraUFkT1pueGxiNWd4?=
 =?utf-8?B?M1Q3TkRlSFhKRFB3QVNaV01xSlVGSTB2U3AvbDB2YTNENUg4RCs4WVprVHNX?=
 =?utf-8?B?Qy9jQzArN1NvYzl2VXhyZHJ2VldGdThOSklqMzZtM3dRSUFJOXZVVk9LcndT?=
 =?utf-8?B?U0NrZ0VweTJVT3l6MlBiOXJ2UXlkL3FYUWFyNjBIM2ZQakV6YXBPYjM0WHds?=
 =?utf-8?B?Uk9qVGRVOU80RjdaSUNHVmI0YllmUU1Hc0V3NHFGWFB3QVN4TnZ4dVVlN0hD?=
 =?utf-8?B?TmgxUm5HRzFDSkR5L1MwZW9IeXI5bllTTklZS1BnVFlYcjJrTGF6ZUxLY1My?=
 =?utf-8?B?VlpqTzErT29GMDRGdGx5ZEdFY2RTNU9rcEwvK240THBreFE1SkpmbVBJYU8w?=
 =?utf-8?B?WnpoaHpXY2xERVB1YzBzWFM4c0J6VThFVmd4allEd0lVUGlKTE91SW54YVkz?=
 =?utf-8?B?MFJ4Z3d5bVBVV3dxWUdwRHlLQVk4L1A4cmNPV1Q1TTkveUdSc0RXbDJsbWNK?=
 =?utf-8?B?Z3h6ZlRDTHVBalVXd0dSS0ZhdWRlRTJoUm5idzN1TG9OZjR5ck45SjZBWjd6?=
 =?utf-8?B?Lzk2eGpXMlJKV2lOR010eENVY2dsNjErZEk3TmxQUjFzZHoweGF4cUswY2VR?=
 =?utf-8?B?UmRNdHhCSEhhMU12cHFZN1hLTTQxVEduQmREbTQrc2x3dFV1czArSnBUcEZ6?=
 =?utf-8?B?RmR3OTFzcytFRm1yZCsyQUt4V0dHWXJLTkpPQXJwSHdWbDFqNFhxM1VFcFIx?=
 =?utf-8?B?TEIzT3d2L1FiL3AzZkJDQXFhcXBqQjhKZkZON0tJdDNaNzh3ekttTVVJNm5t?=
 =?utf-8?B?cUluQ3dWc293QlJYOVV3Rkh5VGxDbGt2K1g1RUw4dFNKQ09zRHIyS1pQeDJx?=
 =?utf-8?B?eW9uWEFsOW1SY1huOEpkVjNpVmljQzhIZjhiNVhwU050SlVKTHJmZDFLMzMr?=
 =?utf-8?B?bm1KRDdZV2RwK2ZpK1RLZUx1bENEcldub3dRT2lJZE9CUUdYNG1PRkJCUzVU?=
 =?utf-8?B?eWc5QnY1em50NnpLMFJLRW1Rclp4by9Jd091VWEzeXBMZExEU2lrYUdXMitN?=
 =?utf-8?B?c3dMQUFIYkNubWRaVE8xVTg5bUNheU5LOVdMYkgrYVRVbVV5YVI2WWEzZEti?=
 =?utf-8?B?UEhPNklyZjR3b3ExT0M0cFFybnBMbjlTQ1UyNVQ1eXlBZTZ4cUV6U0IxamNw?=
 =?utf-8?B?MmVJZ0szeTJBYVNlOTQ0WmE0U21nTm9QTkY1VWs0T3AvWnZQTXNUc0JYQ0Vm?=
 =?utf-8?B?SFRycnM1Zy9KRWZQRnUvVFJxMkdKKy9DelV4NHo3RlM1VERWaE95T0R6Y1Jj?=
 =?utf-8?B?dW5KYTBLOSt4Nm9SQnVqU2cwNHFUdXNSQXZva0IrdDVzdTh0Wkk3bjVkQ2JG?=
 =?utf-8?B?SGJvUWVnRzR2NlhpSG04V0hYa05ncXZvNzU3dSs4ODR4YmZUU1NOL3E3dHZ0?=
 =?utf-8?B?MlhzbTRXemZtaTdkZDFuT1lnam5kNXhzZmJUcHRNQy9nckJZaXFWZVN3Z1Nl?=
 =?utf-8?B?UlBpditpT2ZUMUdUZG8xdjBIQnVUNm8vajNMWHB2WDJENVo4Q3FQZzRlVGVj?=
 =?utf-8?B?b3h4dTJBZWduVHBmRmtINU1jbm5tNU4vaUdjdk5ReUxwOEtZUTZ2anJ2UlAv?=
 =?utf-8?B?QWVraUNlRkpIYWZ5TXFmdG90QnprdzVTU2FLWEdGUGtsM1ZjdUdZOG5IZkNP?=
 =?utf-8?B?ZXRXdWo2MFlveVA1dmpCSGtBSGg4alZDLzIzajBwdkd4cWVFQUNqcDliTDFX?=
 =?utf-8?B?U1FzQmVTVmZsYzcwQ0dua2haOUg4QS9mbVdKdWRKSkYxQzNWSGhLN0N6UGtq?=
 =?utf-8?B?VTZkSGgrOGRMY0JTeDdvS2FFcUdxUjNLV1Zjb1ViOU9tam5aYkFZQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <73A5EBBF18189943B887DB0E3B9018D3@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10711.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ddc683b-19be-4123-5857-08df62384cb2
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 03:36:45.3177
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Pj3/FQydtUGEGpd5XalUNpzTVH8E1nfv9z6Gvh3I71Rr7TjAvWIA8oIXvPDuaXglR56r8+XRtBkJ1cFUjTxzjQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8568
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_193654_795930_86226B41 
X-CRM114-Status: GOOD (  21.30  )
X-Spam-Score: -2.1 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMi8yMiAxMzo1NSwgSEFHSU8gS0FaVUhJVE8o6JCp5bC+IOS4gOS7gSkgd3JvdGU6
DQo+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPj4+IC0tLS0tT3JpZ2luYWwgTWVzc2Fn
ZS0tLS0tDQo+Pj4gSGkgS2F6dWhpdG8sDQo+Pj4NCj4+PiBUaGlzIHBhdGNoIGZpeGVzIHNldmVy
YWwgcmVzb3VyY2UgbGVhayBpc3N1ZXMgdGhhdCBjYW4gb2NjdXIgZHVyaW5nIGFsbG9jYXRpb24g
ZmFpbHVyZXMgYW5kIHZtY29yZWluZm8NCj4+PiBwYXJzaW5nIGZhaWx1cmVzLg0KPj4+DQo+Pj4g
U3VtbWFyeSBvZiBjaGFuZ2VzOg0KPj4+IEZyZWUgdGhlIGJpdG1hcCBzdHJ1Y3R1cmUgaWYgYml0
bWFwIGJ1ZmZlciBhbGxvY2F0aW9uIGZhaWxzIGluIGluaXRpYWxpemVfYml0bWFwX21lbW9yeSgp
Lg0KPj4+IERlZmVyIGFzc2lnbm1lbnQgb2YgaW5mby0+Yml0bWFwX21lbW9yeSB1bnRpbCB2YWxp
ZF9wYWdlcyBoYXMgYmVlbiBzdWNjZXNzZnVsbHkgYWxsb2NhdGVkLCBhdm9pZGluZyBhDQo+Pj4g
ZGFuZ2xpbmcgcG9pbnRlciBvbiBhbGxvY2F0aW9uIGZhaWx1cmUuDQo+Pj4gUHJlc2VydmUgdGhl
IG9yaWdpbmFsIGJ1ZmZlciB3aGVuIHJlYWxsb2MoKSBmYWlscyBpbiB3cml0ZV9lcmFzZWluZm8o
KSBhbmQgcmVhc3NlbWJsZV9rZHVtcF9wYWdlcygpLA0KPj4+IGFsbG93aW5nIGl0IHRvIGJlIHBy
b3Blcmx5IGZyZWVkIG9uIHRoZSBlcnJvciBwYXRoLg0KPj4+IENsb3NlIC9zeXMva2VybmVsL3Zt
Y29yZWluZm8gd2hlbiByZWFkaW5nIG9yIHBhcnNpbmcgaXRzIGNvbnRlbnRzIGZhaWxzIGluIGdl
dF9zeXNfa2VybmVsX3ZtY29yZWluZm8oKS4NCj4+Pg0KPj4+IFRoZXNlIGNoYW5nZXMgaW1wcm92
ZSByZXNvdXJjZSBjbGVhbnVwIGluIGVycm9yIHBhdGhzIGFuZCBwcmV2ZW50IG1lbW9yeSBhbmQg
ZmlsZSBkZXNjcmlwdG9yIGxlYWtzLg0KPj4+DQo+Pj4gUFI6IGh0dHBzOi8vZ2l0aHViLmNvbS9t
YWtlZHVtcGZpbGUvbWFrZWR1bXBmaWxlL3B1bGwvMjINCj4+Pg0KPj4+IENvdWxkIHlvdSBwbGVh
c2UgcmV2aWV3IHRoaXMgY2hhbmdlPw0KPj4+DQo+Pj4gVGhhbmtzLA0KPj4+IFN1cmVzaCBIIEEN
Cj4+IEhpIFN1cmVzaCwNCj4+DQo+PiBUaGFuayB5b3UgZm9yIHRoZSBwYXRjaC4gIFdlIGhhdmUg
c29tZSB0YXNrcyBpbiBvdXIgcXVldWUsIHBsZWFzZSB3YWl0DQo+PiBmb3IgYSB3aGlsZS4gIE5v
cm1hbGx5IHdlIHVzZSB0aGlzIGxpc3QgdG8gZGlzY3Vzcywgc28gSSBwYXN0ZSBpdCBiZWxvdy4N
Cj4+DQo+PiBUaGFua3MsDQo+PiBLYXp1DQo+Pg0KPj4gLS0NCj4+ICBGcm9tIDZiY2E3MzRiNGRh
MmExOWY4NmY1MWY3ZGI5NjY1OGIxNTcxYjcyZWUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxDQo+
PiBGcm9tOiBTdXJlc2ggSCBBIDxTdXJlc2guSEFAYm13dGVjaHdvcmtzLmluPg0KPj4gRGF0ZTog
VHVlLCA4IERlYyAyMDI2IDEzOjA5OjQyICswNTMwDQo+PiBTdWJqZWN0OiBbUEFUQ0hdIEZpeCBy
ZXNvdXJjZSBsZWFrcyBvbiBhbGxvY2F0aW9uIGFuZCBwYXJzZSBlcnJvcnMNCj4+DQo+PiBGcmVl
IHRoZSBiaXRtYXAgc3RydWN0dXJlIGlmIGl0cyBidWZmZXIgYWxsb2NhdGlvbiBmYWlscy4gRGVm
ZXINCj4+IHB1Ymxpc2hpbmcgdGhlIGJpdG1hcCBwb2ludGVyIHVudGlsIHZhbGlkX3BhZ2VzIGhh
cyBiZWVuIGFsbG9jYXRlZCwNCj4+IGF2b2lkaW5nIGEgZGFuZ2xpbmcgcG9pbnRlciBpZiB0aGF0
IGFsbG9jYXRpb24gZmFpbHMuDQo+Pg0KPj4gUHJlc2VydmUgdGhlIG9yaWdpbmFsIGJ1ZmZlciB3
aGVuIHJlYWxsb2MoKSBmYWlscyB3aGlsZSB3cml0aW5nIGVyYXNlDQo+PiBpbmZvcm1hdGlvbiBv
ciByZWFzc2VtYmxpbmcgc3BsaXQgZHVtcGZpbGVzLCBhbGxvd2luZyBpdCB0byBiZSBmcmVlZA0K
Pj4gb24gdGhlIGVycm9yIHBhdGguDQo+Pg0KPj4gQ2xvc2UgL3N5cy9rZXJuZWwvdm1jb3JlaW5m
byB3aGVuIHJlYWRpbmcgb3IgcGFyc2luZyBpdHMgY29udGVudHMgZmFpbHMuDQo+Pg0KPj4gU2ln
bmVkLW9mZi1ieTogU3VyZXNoIEggQSA8U3VyZXNoLkhBQGJtd3RlY2h3b3Jrcy5pbj4NCj4gVGhl
IHBhdGNoIGxvb2tzIGdvb2QgdG8gbWUuDQo+DQo+IEFja2VkLWJ5OiBLYXp1aGl0byBIYWdpbyA8
a2F6dWhpdG8uaGFnaW9AbmVjLmNvbT4NCj4NCj4gVGhhbmtzLA0KPiBLYXp1DQo+DQo+PiAtLS0N
Cj4+ICAgbWFrZWR1bXBmaWxlLmMgfCAxOCArKysrKysrKysrKystLS0tLS0NCj4+ICAgMSBmaWxl
IGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQo+Pg0KPj4gZGlmZiAt
LWdpdCBhL21ha2VkdW1wZmlsZS5jIGIvbWFrZWR1bXBmaWxlLmMNCj4+IGluZGV4IGIyMTkxN2Iu
LjcwNmQxN2MgMTAwNjQ0DQo+PiAtLS0gYS9tYWtlZHVtcGZpbGUuYw0KPj4gKysrIGIvbWFrZWR1
bXBmaWxlLmMNCj4+IEBAIC0zOTk1LDYgKzM5OTUsNyBAQCBpbml0aWFsaXplX2JpdG1hcF9tZW1v
cnkodm9pZCkNCj4+ICAgCWlmIChibXAtPmJ1ZiA9PSBOVUxMKSB7DQo+PiAgIAkJRVJSTVNHKCJD
YW4ndCBhbGxvY2F0ZSBtZW1vcnkgZm9yIHRoZSBiaXRtYXAgYnVmZmVyLiAlc1xuIiwNCj4+ICAg
CQkgICAgc3RyZXJyb3IoZXJybm8pKTsNCj4+ICsJCWZyZWUoYm1wKTsNCj4+ICAgCQlyZXR1cm4g
RkFMU0U7DQo+PiAgIAl9DQo+PiAgIAlibXAtPmZkICAgICAgICA9IGluZm8tPmZkX21lbW9yeTsN
Cj4+IEBAIC00MDAyLDcgKzQwMDMsNiBAQCBpbml0aWFsaXplX2JpdG1hcF9tZW1vcnkodm9pZCkN
Cj4+ICAgCWJtcC0+bm9fYmxvY2sgID0gLTE7DQo+PiAgIAltZW1zZXQoYm1wLT5idWYsIDAsIEJV
RlNJWkVfQklUTUFQKTsNCj4+ICAgCWJtcC0+b2Zmc2V0ID0gYml0bWFwX29mZnNldCArIGJpdG1h
cF9sZW4gLyAyOw0KPj4gLQlpbmZvLT5iaXRtYXBfbWVtb3J5ID0gYm1wOw0KPj4NCj4+ICAgCWlm
IChkaC0+aGVhZGVyX3ZlcnNpb24gPj0gNikNCj4+ICAgCQltYXhfc2VjdF9sZW4gPSBkaXZpZGV1
cChraC0+bWF4X21hcG5yXzY0LCBCSVRNQVBfU0VDVF9MRU4pOw0KPj4gQEAgLTQwMTcsNiArNDAx
Nyw3IEBAIGluaXRpYWxpemVfYml0bWFwX21lbW9yeSh2b2lkKQ0KPj4gICAJCXJldHVybiBGQUxT
RTsNCj4+ICAgCX0NCj4+ICAgCWluZm8tPnZhbGlkX3BhZ2VzX251bSA9IG1heF9zZWN0X2xlbjsN
Cj4+ICsJaW5mby0+Yml0bWFwX21lbW9yeSA9IGJtcDsNCj4+ICAgCWZvciAoaSA9IDEsIHBmbiA9
IDA7IGkgPCBtYXhfc2VjdF9sZW47IGkrKykgew0KPj4gICAJCWluZm8tPnZhbGlkX3BhZ2VzW2ld
ID0gaW5mby0+dmFsaWRfcGFnZXNbaSAtIDFdOw0KPj4gICAJCWZvciAoaiA9IDA7IGogPCBCSVRN
QVBfU0VDVF9MRU47IGorKywgcGZuKyspDQo+PiBAQCAtOTI5MSw3ICs5MjkyLDcgQEAgd3JpdGVf
ZXJhc2VpbmZvKHN0cnVjdCBjYWNoZV9kYXRhICpjZF9wYWdlLCB1bnNpZ25lZCBsb25nICpzaXpl
X291dCkNCj4+ICAgCWludCBpLCBqLCBvYnVmX3NpemUgPSAwLCBlaV9zaXplID0gMDsNCj4+ICAg
CWludCByZXQgPSBGQUxTRTsNCj4+ICAgCXVuc2lnbmVkIGxvbmcgc2l6ZV9lcmFzZWluZm8gPSAw
Ow0KPj4gLQljaGFyICpvYnVmID0gTlVMTDsNCj4+ICsJY2hhciAqb2J1ZiA9IE5VTEwsICpvYnVm
X3RlbXA7DQo+PiAgIAljaGFyIHNpemVfc3RyW01BWF9TSVpFX1NUUl9MRU5dOw0KPj4NCj4+ICAg
CWZvciAoaSA9IDE7IGkgPCBudW1fZXJhc2VfaW5mbzsgaSsrKSB7DQo+PiBAQCAtOTMxNiwxMiAr
OTMxNywxNCBAQCB3cml0ZV9lcmFzZWluZm8oc3RydWN0IGNhY2hlX2RhdGEgKmNkX3BhZ2UsIHVu
c2lnbmVkIGxvbmcgKnNpemVfb3V0KQ0KPj4gICAJCQkgKi8NCj4+ICAgCQkJaWYgKGVpX3NpemUg
PiBvYnVmX3NpemUpIHsNCj4+ICAgCQkJCW9idWZfc2l6ZSA9IGVpX3NpemU7DQo+PiAtCQkJCW9i
dWYgPSByZWFsbG9jKG9idWYsIG9idWZfc2l6ZSk7DQo+PiAtCQkJCWlmICghb2J1Zikgew0KPj4g
KwkJCQlvYnVmX3RlbXAgPSByZWFsbG9jKG9idWYsIG9idWZfc2l6ZSk7DQo+PiArCQkJCWlmICgh
b2J1Zl90ZW1wKSB7DQo+PiAgIAkJCQkJRVJSTVNHKCJDYW4ndCBhbGxvY2F0ZSBtZW1vcnkgZm9y
Ig0KPj4gICAJCQkJCQkiIG91dHB1dCBidWZmZXJcbiIpOw0KPj4gKwkJCQkJZnJlZShvYnVmKTsN
Cj4+ICAgCQkJCQlyZXR1cm4gRkFMU0U7DQo+PiAgIAkJCQl9DQo+PiArCQkJCW9idWYgPSBvYnVm
X3RlbXA7DQo+PiAgIAkJCX0NCj4+ICAgCQkJc3ByaW50ZihvYnVmLCAiZXJhc2UgJXMgJXMiLCBl
cmFzZV9pbmZvW2ldLnN5bWJvbF9leHByLA0KPj4gICAJCQkJCQkJc2l6ZV9zdHIpOw0KPj4gQEAg
LTExMzg2LDcgKzExMzg5LDcgQEAgcmVhc3NlbWJsZV9rZHVtcF9wYWdlcyh2b2lkKQ0KPj4gICAJ
c3RydWN0IHBhZ2VfZGVzYyBwZCwgcGRfemVybzsNCj4+ICAgCXN0cnVjdCBjYWNoZV9kYXRhIGNk
X3BkLCBjZF9kYXRhOw0KPj4gICAJc3RydWN0IHRpbWVzcGVjIHRzX3N0YXJ0Ow0KPj4gLQljaGFy
ICpkYXRhID0gTlVMTDsNCj4+ICsJY2hhciAqZGF0YSA9IE5VTEwsICpyZWFsbG9jX2RhdGE7DQo+
PiAgIAl1bnNpZ25lZCBsb25nIGRhdGFfYnVmX3NpemUgPSBpbmZvLT5wYWdlX3NpemU7DQo+Pg0K
Pj4gICAJaWYgKCFwcmVwYXJlX2JpdG1hcDJfYnVmZmVyKCkpDQo+PiBAQCAtMTE1MTYsMTEgKzEx
NTE5LDEyIEBAIHJlYXNzZW1ibGVfa2R1bXBfcGFnZXModm9pZCkNCj4+DQo+PiAgIAkJaWYgKFNQ
TElUVElOR19TSVpFX0VJKGkpID4gZGF0YV9idWZfc2l6ZSkgew0KPj4gICAJCQlkYXRhX2J1Zl9z
aXplID0gU1BMSVRUSU5HX1NJWkVfRUkoaSk7DQo+PiAtCQkJaWYgKChkYXRhID0gcmVhbGxvYyhk
YXRhLCBkYXRhX2J1Zl9zaXplKSkgPT0gTlVMTCkgew0KPj4gKwkJCWlmICgocmVhbGxvY19kYXRh
ID0gcmVhbGxvYyhkYXRhLCBkYXRhX2J1Zl9zaXplKSkgPT0gTlVMTCkgew0KPj4gICAJCQkJRVJS
TVNHKCJDYW4ndCBhbGxvY2F0ZSBtZW1vcnkgZm9yIGVyYXNlaW5mbyINCj4+ICAgCQkJCQkiIGRh
dGEuXG4iKTsNCj4+ICAgCQkJCWdvdG8gb3V0Ow0KPj4gICAJCQl9DQo+PiArCQkJZGF0YSA9IHJl
YWxsb2NfZGF0YTsNCj4+ICAgCQl9DQo+PiAgIAkJaWYgKChmZCA9IG9wZW4oU1BMSVRUSU5HX0RV
TVBGSUxFKGkpLCBPX1JET05MWSkpIDwgMCkgew0KPj4gICAJCQlFUlJNU0coIkNhbid0IG9wZW4g
YSBmaWxlKCVzKS4gJXNcbiIsDQo+PiBAQCAtMTIwNDQsMTIgKzEyMDQ4LDE0IEBAIHN0YXRpYyBp
bnQgZ2V0X3N5c19rZXJuZWxfdm1jb3JlaW5mbyh1aW50NjRfdCAqYWRkciwgdWludDY0X3QgKmxl
bikNCj4+ICAgCWlmICghZmdldHMobGluZSwgc2l6ZW9mKGxpbmUpLCBmcCkpIHsNCj4+ICAgCQlF
UlJNU0coIkNhbm5vdCBwYXJzZSAlczogJXMsIGZnZXRzIGZhaWxlZC5cbiIsDQo+PiAgIAkJICAg
ICAgICIvc3lzL2tlcm5lbC92bWNvcmVpbmZvIiwgc3RyZXJyb3IoZXJybm8pKTsNCj4+ICsJCWZj
bG9zZShmcCk7DQo+PiAgIAkJcmV0dXJuIEZBTFNFOw0KPj4gICAJfQ0KPj4gICAJY291bnQgPSBz
c2NhbmYobGluZSwgIiVMeCAlTHgiLCAmdGVtcCwgJnRlbXAyKTsNCj4+ICAgCWlmIChjb3VudCAh
PSAyKSB7DQo+PiAgIAkJRVJSTVNHKCJDYW5ub3QgcGFyc2UgJXM6ICVzLCBzc2NhbmYgZmFpbGVk
LlxuIiwNCj4+ICAgCQkgICAgICAgIi9zeXMva2VybmVsL3ZtY29yZWluZm8iLCBzdHJlcnJvcihl
cnJubykpOw0KPj4gKwkJZmNsb3NlKGZwKTsNCj4+ICAgCQlyZXR1cm4gRkFMU0U7DQo+PiAgIAl9
DQoNCg0KVGhhbmtzIGZvciB0aGUgcGF0Y2guIEnigJl2ZSByZXZpZXdlZCB0aGUgY29udGVudHMg
YW5kDQppdCBsb29rcyBjb3JyZWN0LiBJIGFwcHJvdmUgaXQuDQoNCkFzIGZvciB0aGUgcmVmbGVj
dGlvbiBvbiBHaXRIdWLigJRhcG9sb2dpZXMsIGJ1dCB0aGF0IHdpbGwNCmhhdmUgdG8gd2FpdCB1
bnRpbCBuZXh0IHllYXIuDQoNCkFja2VkLWJ5OiBNYXNhbWl0c3UgWWFtYXpha2kgPG0teWFtYXph
a2kyQG5lYy5jb20+DQo=

