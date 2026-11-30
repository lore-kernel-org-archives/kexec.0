Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62009606A31C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 05:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HNk/LbIk;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=lz+V3cTt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8EQ5jXULpyhX32bdec+dvrzVSgIYPoIo4Tkh5xSQ1U=; b=HNk/LbIkNSIB5YpMEw38LIhDaz
	sRfCMkuGNBY9EXrTke76/YpQgYDCgzDUR/t63LJl35ydVVLFvnzjOyJG1ou/raatY8Rt+1pQk9MCT
	bBau6kAQT+VwGsLBzE9DaChxUoRYaQ+TbOTe1UZ5WIoAF+q7i78XNj1TDwbAOQ+xZBTS8aLdrLlAW
	DNMGNCpFDKdQbj5aAXRktmY+AkzcU9PAfhhV3vVyamJa1XTA3MG/dLD1JIUZ12vMRVnU5buy+8nXw
	GitRt2puYJSLNfPaMkpxTimOqDv2LrPvhYFyY6O8WgNtYPjlYScWX2JgwWq1QItM8xaR3qg5pE501
	FQsaFy/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXth5-00000003FpR-3IOB;
	Mon, 30 Nov 2026 05:12:51 +0000
Received: from mail-japanwestazon11010055.outbound.protection.outlook.com ([52.101.228.55] helo=OS0P286CU011.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXth2-00000003Fox-3T3E
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 05:12:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xjd7DPxCdxePQtI7TkMnHAXleJjdJGJSDKBB1iFHs0iuLrQzOviioXJdt3TQzBuDAXjUdJBt2kIyNLUE+xDsF1KilRfgAQa6UiAWOmUW76CExHM0YxmfnHhKDXp9eSlJ4Nk0Q+ffSs4hqjqP7mCWqj7RHAkDv6LY7F8z+Vyw2cCJmdaEm29FQbipKkY9sLsFU7VGELhdqrYzVqMhUlUIr+AnQ8HGIpRzufqqXk193z8Hg11QMXnN1KF3v5m1rjANMMlJfUavTg7bLvRXThCSTfMCazdij/meWYxPQRKvJo2eE0mp/xLzaHBFcJHc+iZ0UQRWQ/fvzr4Eki++AIkpBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K8EQ5jXULpyhX32bdec+dvrzVSgIYPoIo4Tkh5xSQ1U=;
 b=eKGRzwzBZyjyjGEZkZ3SLFROU6+8FYhL8QgiCRQhFBh9CmIE6W5z4y6nkioKNil1bAje05gxQExNY89IR0A+bl6yiR7Bp/VD2j8l2+B7MXr22EVcocrixRchV19pEUYzAwi8DEDkuzlF7mE+RW+xz+6AefoCdkxsK2mK/Y6H7v27e21Q8XPz8Ggxcc0X1k0PSfHB+9R4yWCa9xvjV2ixeaAkts5/n+pNPI+v6o554xi8x27M5TD35md0iwYOrAbVrvjGBJONcDkmdhV1UEaC/JX5QqDlt30OzvQU//2SgotsW2/p7cS13MpHdCO0ZfsK4e+NiTXSWSbFXAWPdSnRsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K8EQ5jXULpyhX32bdec+dvrzVSgIYPoIo4Tkh5xSQ1U=;
 b=lz+V3cTt1FlHlLPRV7yP1GyTUxd7urzCLlyUKsph64ed9coJ7vIzzE4Bg4zc6lTpPEKElO5ao3wY+vmhg7mcZBPJWgyjpfurzZEHV3iYmkuL1mXg8DUBVnV1cgpaFoNHYdb5pWMi4dRSrWdyuP0Jb9TkGfEY3sxfbUneMjvJ7OhONUPQSnbJD2GGafWBUd3C5z8MFHGfnaWZo0Um6Lm8zlRflyOE5c+uhotCNzpjNrXB/vh8yuyH/rklIkZ0TLKgI7MtQ/w/2oi/rqQYRZ8g0Q3jlaK3/Bi3cBmYKDDh2CNpy5ZQh6ywpO2KkA+U33UI2Et1iOUGFpdYZq8wb1moLQ==
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 (2603:1096:400:2a7::12) by TYWPR01MB10775.jpnprd01.prod.outlook.com
 (2603:1096:400:2a7::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 05:12:41 +0000
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe]) by TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:12:41 +0000
From: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
To: Yenda Li <yuandali@meta.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, Kazuhito Hagio <k-hagio-ab@nec.com>
CC: Tao Liu <ltao@redhat.com>
Subject: Re: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Topic: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Index: AQHdcIC1cuvqLmFU2kmEOM30ZfyRH7dGMdCA
Date: Mon, 30 Nov 2026 05:12:41 +0000
Message-ID: <ed7fbbc2-265d-4fb8-a290-bff9127f9253@nec.com>
References: <20261109192811.1367226-1-yuandali@meta.com>
In-Reply-To: <20261109192811.1367226-1-yuandali@meta.com>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYWPR01MB10711:EE_|TYWPR01MB10775:EE_
x-ms-office365-filtering-correlation-id: 3c226a3d-ce10-478f-465c-08df4ea08f3c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: 3/abKlRkVpdSf3erO3W/UK6YwsPAopAUq+g0S0WCT7f5NfVKlnFQ1zxIuJEAcTki2OzAv+Hi5Z/WofNvTTw+PT0ct8Q/GCNU0q2ByvXRaUmoug5uqBMjtSlO3d6AQUE/2ayn7hRlL9aTQbxT50StNj2iWSL8bCbVmaSCbeFktQ46zRbfElOYuZn1I8ZO/F0CLfRMn8Uc9Ms5caqi2hGFoEF4PrCcVEv9DGS3HbwWRtaiYplqhpSvHUNVLtcMFHKRYx2viJHnwX+80WuzeYJedc7z5IAkCwnR62jePHBmD6rxIcMeetSleirZM20JAXkrpYyGDXCzzTCriPJF6y88MFgalso5ItdhYs6bnshftsiJ9of1wHFvMKUpCep0gRRnDNs3z8QIKFkEmYpejuneZeMyU3fjqHOqcrLeK6HXEXTyDuU18P4DXdFrNWzBY4erGkObA+wPO8UZ16ny8xigE0Ntn5gvvxjABS1r5RIm0Ox46YDtml/8c6alzOK0iYhywaQz4hqn3Fvxv/qLzMH5kq7j9rS5a2ccL9rdcjnp3ufyiwZnJ4gDNqiSxnivkzHNEkzZ8r+Mv3ISdWOHDAYw1mApYN35k3+TrYxjsEEXZQoNA66oND7ZBQdXumQiIofVMBiROa63DOJV777wZr9fuiB4Xiwn7T3hrDZHhgd1M2xI7S5nRtA3P1o6DU/v4HWulPnolBSXGdzDCz1BKtkk03AnZrSYLT5/SPtWTXckf20=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYWPR01MB10711.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S1RhMktBWjg5TEQzZC9FVFphRTErdkxBK21lZmhtaUV2aDhIMm91QzlRVmVR?=
 =?utf-8?B?ME5BWkIrQjk4dmJ0clIxSVFoRXJnVFVPV3NVRFJ4SEZTbkhVS1F5NjlkaFVp?=
 =?utf-8?B?b0c4MWpKR2cxN2ZDTlhVSmhqQW1Uc2FUb201Wk40Q3VVcW83b2tGejVIN0RN?=
 =?utf-8?B?UXJjUHlHT2FxZ3BGQVA4YmU0VmtaemJOVWVjVjBJbTZkY1QvaklQWjdSR1Y2?=
 =?utf-8?B?b0tCNmVpQWVWNlRTaE1GSmRLOFJZWnVyeG1VOGYrQ1czWUhHUk9yR1UzN3Yw?=
 =?utf-8?B?b1luQmVuZk9nU0xsekxEZWhsMndxV3hzM01XcHhHMkJMRmVVZkF0YlA4MW8v?=
 =?utf-8?B?TkRNcVFGUERxaG5MQnUvOVloZ2NuUENndnEwUHBab00rc3BtcUZtZ2lkY3BI?=
 =?utf-8?B?ZWVhQ3hUMzhtOFRNVFROSnkyVHFVLytUcGVRQWwyNE9iRWk1SXhUbXhURDFF?=
 =?utf-8?B?OUpqNkV6VXo2RHhVRmxjbi9PUUloYmZqcGQvazdwV0hBajdxMUFNMVRnOUIv?=
 =?utf-8?B?amhtOGJpYVYrVFNwY3UxZkF5NlI1U3ZtNW90NGhGTng1RG9EMDQwa0lCR0lK?=
 =?utf-8?B?Rnk5d1Z5S0FPMVhOKzRiRlJuNk5veEdaYmw2dVVnWTRxdWpILzFDKzhvY0x6?=
 =?utf-8?B?bEl6cWVtdXVWaFRIb0VrdjZJVzh1dmV3WkxBRmZwQ0J1N1BBZEhmS2V1aUlw?=
 =?utf-8?B?ZHU1by9xMkpsMzRQOWJiZ2Q0TE1WOGRKN3EvUk5kb3ViZUJYSkdndWJGUjhj?=
 =?utf-8?B?QUFlUnF0NWxxd1NDV2pUV1ZHNnhwRldNZGdnZ1JYTlE5Q2VsNmI2RDNqelVt?=
 =?utf-8?B?ZXFhaG1iNDRRSkxVUTFLdFEzS0FVemQ4WHQ3UHVZek83Q3R4YUxMUElLMmda?=
 =?utf-8?B?NWgybGtrSE5kMFFzRXRBVEJhSTBycGs1cG9PM3FKalFKOWFodVpPVnJJQk9q?=
 =?utf-8?B?WU1FWHQ0Y0QrVUF4cFlUNnNxOXJDaDB1M0hUdmZWMWNxY1FlUnpNVkRpOVJ4?=
 =?utf-8?B?dzVLVnp1aUtqRVhpcWxmd1JVSm1Mdi9WMDQydXdndjJDbjJiVGZhWHBPd1NI?=
 =?utf-8?B?NmVldTBiUUh3QXAwQk84dWhRUk9HMTFLSmlQL0xad1VHZEo2OGtJM056Z3pm?=
 =?utf-8?B?ZjlJQjREOTNhMHNWWDUwUHdSNWREOHhrcFFjc0haWklBYlIvODlvQWNYelp5?=
 =?utf-8?B?Nlc5YWUzcVMzOGUyMk80Z3BxbjRzR1d6bHhQWlFoMjU2VHdJaEJjSjg0ZDFT?=
 =?utf-8?B?a1FoVlBzalZwUTEyVWZLYUdhRDNoNTk2MWZDSDQwRFpseFAxY0RvSllCTDVP?=
 =?utf-8?B?ckZLUFJiZzFNZGxhL2NLdWZielVDUXRkRE1kcXRETHExUXRsL0NFUXJyaGx0?=
 =?utf-8?B?S2dVcDUzRUVjeG1qajk0cC83TEgyZG51WEJZeWplYXZYQWZsZ1oydXdRaWFX?=
 =?utf-8?B?Z3N3UVYzNXgzM2tIeFdtTDRJaDNST0V5NUhYTzVjekpIUFQxMThtamhlSjEv?=
 =?utf-8?B?bWYzS0srN2ptMUhpREU4dmNPRHhXNlJ2TVdOaElCZEZTQ1NpRVF3ZEtBc3lO?=
 =?utf-8?B?cllHZlFESGd3V1dGWWg0UXRtaDdQbXYybm5Wa2VwQUs5Q0ZXb01temoxNnpD?=
 =?utf-8?B?R3E1SytmZFhNdzhvV2t0dVNGNkRhMjd4dVE5aXZzcUo2L2tSU0duVzI1Z2dD?=
 =?utf-8?B?Y1BmSit6TXpHZ0VoUFRNQXRpOEVNUHBLdTRPaVRrZXlULzVqQ0ZUUFZ1ZWVm?=
 =?utf-8?B?THRTVG53bTZCbzJiREo3RS9TNDJyUjVZNkZ6MS9nNnRXNVFIVDNLaTdlWVd6?=
 =?utf-8?B?em9IMm1MWmJCajRybHg1Qm9ZdFg4RUJydk9nalp6VzJhYjBxZnVaaEJSSWFM?=
 =?utf-8?B?b2hoVDJiMjFNT1B6ZkJHTGVrV1pKU3oxb1hxaEYyK0JlNDZoZEU1Y2M4elpv?=
 =?utf-8?B?Q0YzSFRvRlpjQkxyVVNGUFB4em12ZloyUnJ0QktCZ1ZnU0twY2tFOEpHS3dw?=
 =?utf-8?B?cGV0SmZIVWcvd1h1OHZPMWtHYTB3UEFjT1dVVGQwOUxubUpVWGJ4S2h1bGhw?=
 =?utf-8?B?NXZLa2QxMThsRllsT1VPSWtjV0c4eXBIYnhoRUkyZVlDZzZuMkJvaEQyc1FN?=
 =?utf-8?B?T2gyVDhXMUJnb0Y1YW8wMFA3NjlJeU9TWVRTMVp5WGNiT3N2TzJkeGpTWVVq?=
 =?utf-8?B?cXZkZHZFWkJUbUM5c25iZEk0SDJydUNUdVZnQ05zSE5RaTVHNWpBR0xJRlhQ?=
 =?utf-8?B?ek85cjRaMjJTL05PZjduTG4vemlCSGFhQlJ3bU5yMzBiYTM3SW40N01jMVls?=
 =?utf-8?B?TCtVSHE3dWJMcTZISmVTRndJSnh4SEp6OENZc0tCRHpJRmd2eFJ3UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <676444731B0ADC47B6F12BB56994CE11@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10711.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c226a3d-ce10-478f-465c-08df4ea08f3c
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 05:12:41.3643
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: exRu6tRm2yQjfcNE9yR9y4Np89dBw56XIfmoAaxD3zHoFbl9dc5OsFqeLTrmZ9ZbZO6fMTW3tNpuP7jP1bTsfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB10775
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_211249_118262_D31B3A5E 
X-CRM114-Status: GOOD (  32.46  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMS8xMCA0OjI4LCBZZW5kYSBMaSB3cm90ZToNCg0KPiBXaGVuIHRoZSBiaXRtYXBz
IGFyZSBmaWxlLWJhY2tlZCAobm9uLWN5Y2xpYyBtb2RlLCBlLmcuIHdpdGgNCj4gLS13b3JrLWRp
ciksIGV4Y2x1ZGVfemVyb19wYWdlc19jeWNsaWMoKSBjYWxscyBzeW5jXzJuZF9iaXRtYXAoKSBm
b3INCj4gZXZlcnkgcGZuIGluIGEgUFRfTE9BRCBzZWdtZW50IGJlZm9yZSBpc19kdW1wYWJsZSgp
LiAgRWFjaCBjYWxsIGRvZXMgYW4NCj4gbHNlZWsoKSBhbmQgYSA0IEtpQiB3cml0ZSgpIG9mIHRo
ZSBjdXJyZW50IGJpdG1hcCBibG9jaywgZXZlbiB3aGVuIHRoZQ0KPiBibG9jayBoYXMgbm90IGNo
YW5nZWQuICBDcmVhdGluZyBhbiBFTEYgZHVtcCB3aXRoIHplcm8tcGFnZSBleGNsdXNpb24NCj4g
dGhlcmVmb3JlIG1ha2VzIG9uZSA0IEtpQiB3cml0ZSgpIHBlciBwYWdlIG9mIG1lbW9yeTogYWJv
dXQgMjY4IG1pbGxpb24NCj4gd3JpdGUoKSBjYWxscywgMSBUaUIgaW4gdG90YWwsIG9uIGEgMSBU
aUIgbWFjaGluZS4NCj4NCj4gVGhlIHN5bmMgaXMgb25seSBuZWVkZWQgd2hlbiBpc19kdW1wYWJs
ZV9maWxlKCkgaXMgYWJvdXQgdG8gbG9hZCBhDQo+IGRpZmZlcmVudCBibG9jayBpbnRvIHRoZSBz
aGFyZWQgYnVmZmVyLCB3aGljaCB3b3VsZCBvdGhlcndpc2UgZHJvcCB0aGUNCj4gYml0cyBjbGVh
cmVkIGJ5IGNsZWFyX2JpdF9vbl8ybmRfYml0bWFwKCkgaW4gdGhlIGN1cnJlbnQgYmxvY2suICBV
c2UNCj4gdGhlIGNvbmRpdGlvbiBpc19kdW1wYWJsZV9maWxlKCkgaXRzZWxmIHVzZXMgdG8gZGVj
aWRlIHRvIHJlbG9hZCwgYW5kDQo+IHN5bmMgb25seSB0aGVuLiAgVGhlIGxhc3QgZGlydHkgYmxv
Y2sgaXMgc3RpbGwgd3JpdHRlbiBieSB0aGUNCj4gc3luY18ybmRfYml0bWFwKCkgY2FsbCB0aGF0
IGZvbGxvd3MgZXhjbHVkZV96ZXJvX3BhZ2VzX2N5Y2xpYygpIGluDQo+IGNyZWF0ZV8ybmRfYml0
bWFwKCkuDQo+DQo+IE1lYXN1cmVkIG9uIGEgMiBHaUIgeDg2XzY0IGd1ZXN0IGltYWdlIHdpdGgN
Cj4gIi1FIC0tbWVzc2FnZS1sZXZlbCAzMSAtZCAzMSAtLXdvcmstZGlyPURJUiIgKGJpdG1hcCBm
aWxlIG9uIGJ0cmZzLA0KPiB3YXJtIHBhZ2UgY2FjaGUpLCBtZWRpYW4gb2YgMTAgcnVucyBlYWNo
Og0KPg0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICBiZWZvcmUgICAgICAgIGFmdGVyDQo+
ICAgIHdhbGwgdGltZSAgICAgICAgICAgICAgIDU1MiBtcyAgICAgICAgMTAwIG1zDQo+ICAgIHdy
aXRlKCkgdG8gYml0bWFwIGZpbGUgIDUyNCwzNTMgICAgICAgODENCj4gICAga2VybmVsIGluc3Ry
dWN0aW9ucyAgICAgMy43MUcgICAgICAgICAwLjI3Rw0KPg0KPiBUaGUgZHVtcCBmaWxlIGFuZCB0
aGUgZmluYWwgYml0bWFwIHdlcmUgYnl0ZS1pZGVudGljYWwgYmVmb3JlIGFuZA0KPiBhZnRlci4N
Cj4NCj4gT24gYSAyNTYgR2lCIEFNRCBFUFlDIHNlcnZlciwgaW4gdGhlIGtkdW1wIGtlcm5lbCB3
aXRoIDQgQ1BVcyBhbmQgdGhlDQo+IHNhbWUgb3B0aW9ucywgbWFrZWR1bXBmaWxlIHRvb2sgMjIu
NyBzIGluc3RlYWQgb2YgOTkuNSBzLCBhbmQgdGhlDQo+IHplcm8tcGFnZSBwYXNzIHRvb2sgMi4x
IHMgaW5zdGVhZCBvZiA3NS45IHMuICBUaGVzZSB3ZXJlIHR3byBkaWZmZXJlbnQNCj4gY3Jhc2hl
cyBvZiB0aGUgc2FtZSBtYWNoaW5lLCB3aXRoIG1ha2VkdW1wZmlsZSAxLjcuOSBiZWZvcmUgYW5k
IGFmdGVyDQo+IGFwcGx5aW5nIHRoaXMgY2hhbmdlOyB0aGUgZnVuY3Rpb24gaXMgaWRlbnRpY2Fs
IGluIDEuOC4wLg0KPg0KPiBEdW1wcyB0aGF0IGtlZXAgdGhlIGJpdG1hcHMgaW4gbWVtb3J5IChj
eWNsaWMgbW9kZSkgYW5kIHRoZQ0KPiBrZHVtcC1jb21wcmVzc2VkIGZvcm1hdHMgYXJlIG5vdCBh
ZmZlY3RlZC4NCj4NCj4gVGhlIHByb2JsZW0gd2FzIGZvdW5kLCBhbmQgdGhpcyBjaGFuZ2UgZHJh
ZnRlZCwgd2l0aCB0aGUgaGVscCBvZiBhbiBBSQ0KPiBjb2RpbmcgYXNzaXN0YW50IChDbGF1ZGUg
Q29kZSksIHdoaWNoIHByb2ZpbGVkIG1ha2VkdW1wZmlsZSB3aXRoIHBlcmYNCj4gYW5kIHN0cmFj
ZSBhbmQgcHJvcG9zZWQgdGhlIGZpeC4gIEkgcmV2aWV3ZWQgdGhlIGNoYW5nZSBhbmQgdGVzdGVk
IGl0DQo+IGFzIGRlc2NyaWJlZCBhYm92ZS4NCj4NCj4gRml4ZXM6IDY3OWE4MThmNzcxNiAoIltQ
QVRDSCAwNy8xM10gSW50ZWdyYXRlIGZpbHRlcmluZyBwcm9jZXNzIGZvciBFTEYgcGF0aC4iKQ0K
PiBTaWduZWQtb2ZmLWJ5OiBZZW5kYSBMaSA8eXVhbmRhbGlAbWV0YS5jb20+DQo+IC0tLQ0KPiAg
IG1ha2VkdW1wZmlsZS5jIHwgOSArKysrKysrKy0NCj4gICAxIGZpbGUgY2hhbmdlZCwgOCBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+DQo+IGRpZmYgLS1naXQgYS9tYWtlZHVtcGZpbGUu
YyBiL21ha2VkdW1wZmlsZS5jDQo+IGluZGV4IGIyMTkxN2IuLmMwMTdlY2EgMTAwNjQ0DQo+IC0t
LSBhL21ha2VkdW1wZmlsZS5jDQo+ICsrKyBiL21ha2VkdW1wZmlsZS5jDQo+IEBAIC02MzE3LDcg
KzYzMTcsMTQgQEAgZXhjbHVkZV96ZXJvX3BhZ2VzX2N5Y2xpYyhzdHJ1Y3QgY3ljbGUgKmN5Y2xl
KQ0KPiAgIAkJaWYgKCFpc19pbl9zZWdzKHBhZGRyKSkNCj4gICAJCQljb250aW51ZTsNCj4gICAN
Cj4gLQkJaWYgKCFzeW5jXzJuZF9iaXRtYXAoKSkNCj4gKwkJLyoNCj4gKwkJICogaXNfZHVtcGFi
bGUoKSByZXJlYWRzIHRoZSBiaXRtYXAgYmxvY2sgZnJvbSB0aGUgYml0bWFwIGZpbGUNCj4gKwkJ
ICogd2hlbiBwZm4gaXMgaW4gYW5vdGhlciBibG9jaywgd2hpY2ggd291bGQgZHJvcCB0aGUgYml0
cw0KPiArCQkgKiBjbGVhcmVkIGJlbG93LiAgV3JpdGUgdGhlIGJsb2NrIGJhY2sgb25seSB0aGVu
OiBzeW5jaW5nIGZvcg0KPiArCQkgKiBldmVyeSBwZm4gY29zdHMgb25lIGxzZWVrKCkgYW5kIG9u
ZSA0IEtpQiB3cml0ZSgpIHBlciBwYWdlLg0KPiArCQkgKi8NCj4gKwkJaWYgKChwZm4gPT0gMCB8
fCBpbmZvLT5iaXRtYXAyLT5ub19ibG9jayAhPSBwZm4gLyBQRk5fQlVGQklUTUFQKQ0KPiArCQkg
ICAgJiYgIXN5bmNfMm5kX2JpdG1hcCgpKQ0KPiAgIAkJCWdvdG8gb3V0X2Vycm9yOw0KPiAgIA0K
PiAgIAkJaWYgKCFpc19kdW1wYWJsZShpbmZvLT5iaXRtYXAyLCBwZm4sIGN5Y2xlKSkNCg0KDQpI
aSBZZW5kYSwNCg0KVGhhbmtzIGZvciB5b3VyIHN1Ym1pdHRpbmcgdGhlIHBhdGNoLiBUaGlzIHBh
dGNoIGFmZmVjdHMgdGhlIG51bWJlciBvZiB0aW1lcw0KDQpXcml0ZSgpIGFuZCBsc2VlaygpIGFy
ZSBjYWxsZWQsIEkgYW0gY3VycmVudGx5IHJldmlld2luZyBpdCBjYXJlZnVsbHkuDQoNCkNvdWxk
IHlvdSBwbGVhc2Ugd2FpdCBhIGxpdHRsZSBsb25nZXIuDQoNCg0KcmVnYXJkcyAsTWFzYQ0K

