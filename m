Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E73606A31A
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 03:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TiYggFXL;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=VWiXjI1C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZBrbJSemRY3dvLhbURlth+sd2e4jbHaZOem56DImRd0=; b=TiYggFXLxv70emLTlQSS2HNNgS
	ft/FvQ6bQEqBeiRbfgvmHJ3QiEQNO8IEtyMoSbBwg2qTjlqMA5La/bwurrehFtYtxVqIBw1vQDGEM
	F73LVLTuRsR+UtI/xfqxpXyy6S31YFIMGNE/E1q9wkhIW2bZO4ThCB9RX8CazNqB1B/Xb7lOpL+I1
	nhP0Oj+PGgeuMrSFrmAhY8CEfsLg71WZshxtGMuvCJEZ4tBAPjca/TfiNaGAvZ1jkrbjEh8YPlILZ
	IY+nyhh9KCUq8JK23qKaRAZBzBybRGWBlO/GFyzqN9r2hlgKRo5g1q0wEsllRJmjZCJbRaNBcvuvs
	E05vxv0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwBM-0000000FxGt-2Ias;
	Fri, 25 Dec 2026 03:41:28 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwBJ-0000000FxGS-3EqN
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 03:41:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gO4TMVBKPxsUATYwN/pAw/DoacOxxtB5j9Ox+sBm3utSQGJokboQQcptog7AiTkW3OsS6xdIewZbOHfoo6z/CVCyj/W3EPDAsfkovh8paYNlpZpLTDn9M9rqs/9xqYk+qDwzAvulk5rM6YUgKd20Lfod1EwlWWcWMb0mnHsLIg6sqnPSybVTurCgpQIga2wxDSpNrmjFas39ZwVnYGK2mtR3HCYcQHVN5bLPQZSxi/f1N2wQN1ttTtQQ8V8EjPXsjbBB/oA6t1xi0y0+by/4k9xhSnlCEUs7TM5oUn1guDBi9SORaiPCiZN0iimg9YJbo/nT35O37TM580liLzJdRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZBrbJSemRY3dvLhbURlth+sd2e4jbHaZOem56DImRd0=;
 b=c0razV3SfnCB7eZuPaFe5sfYJFYY97/mLHcSrfhEa/y4Sw02PTwxHokiRhYppy0eY/fXPSRSZnwGQ3NOtmuX3Saltb4QFj3P0lcGJaUei+ZMbA1NzEDoG2OOYS3Uj7IkRBzBt3sYYVgk0XNdwxkFwxBbHijvYG9xrcMcXkV4BaFjmUqTcyg1wQtjCN0go/Iz0A9Nw5nGUN5XD07w4b25w5EOy2GG9Q4z2zdf+tjchtug6oSKOvBRHQt56oKrKO0rhFgqYO5HFC2zSffwZ7T8m1J++9Zgk5qNZcfkYjtv+OLUHEVMx5iJzfX62T7qWUAsUgtL1BE1U6wt1YUjZDuM1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZBrbJSemRY3dvLhbURlth+sd2e4jbHaZOem56DImRd0=;
 b=VWiXjI1Cc14/bpcUZYWL13qKn51xINGsaQsiFzVDt4wp19XeM/Pb0h6NEgMeW4OAccpUI5BBzk52edn61Xf/6Co9qDMiPDRgk8y5WxdrZThOPEpcWmKWpBLTWF7DJDywP8EquFuOIlwEgwc6Je+hy8tILVcv3g5xT82y8X97d6LC5sMDBivaG/lJ0YYO0Jb+aWAwDMta+058Le2iZ0CqERfBzDQICTipD9/mikM7pGmwS8YG2hFc6eqzXuUaENWTH6H1KnCSfNOoZMCPvk7hkA0lv0iUCv8PRGAhg96DY+0XlcZ0s73iFZ1jEWqJBRS7dS0ZYUmYO7AjdH2CTXD/Gg==
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 (2603:1096:400:2a7::12) by TYCPR01MB8568.jpnprd01.prod.outlook.com
 (2603:1096:400:138::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 03:41:19 +0000
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe]) by TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe%5]) with mapi id 15.21.0755.012; Fri, 25 Dec 2026
 03:41:19 +0000
From: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
To: "kexec@lists.infradead.org" <kexec@lists.infradead.org>
Subject: Re: [PATCH makedumpfile] makedumpfile: avoid PAGESIZE conflict with
 musl
Thread-Topic: [PATCH makedumpfile] makedumpfile: avoid PAGESIZE conflict with
 musl
Thread-Index: AQHdkxytO/C0Ql8kxUGDP1yLSPsXibdtHWAA
Date: Fri, 25 Dec 2026 03:41:18 +0000
Message-ID: <b5efa4d2-76d3-4021-94b1-11a45d7d0c98@nec.com>
References: <20261223203114.3772017-1-giulio.benetti@benettiengineering.com>
In-Reply-To: <20261223203114.3772017-1-giulio.benetti@benettiengineering.com>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYWPR01MB10711:EE_|TYCPR01MB8568:EE_
x-ms-office365-filtering-correlation-id: 647db42d-68fc-40bb-a225-08df6238efbb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|38070700021|261022075727099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: FlmeCYa2QDBvhAreFKOluNa2sOn8f4xEhdmcJGqarISSZyBx8iiUe+2EUHBT3eoStjBqCWv3B+kFKwA8g5Z9N31qLEgvA6iD/83O3J1K/RRLUrBnaodu9zsB7Mjji7yWdngeoO3nScbGFHlwVXsf1R70bplhhAotijvUQlaXwvyoQI+X+OlSXkQYb8X/wZSeo5flHGjN3tk10ilsRl+AeHYbVjdB4Tnb+2R/udajeDKyUL8fjl+Hbnj0AkEo/NxXxTmueHYHjFprJEVhW39yWDPUjpzEP5iVu9zbFzGsDmpWcbrkDVe5ywCBzqrhmdba9E6lefToDB0bSlgexaNlVfe8/i3jbjTunMrI6wnzSifXYL0ItyNPWS9R8EAHP9K63VqwK1f4xATsBd7ZIcUOS+clypy+Iytvw2vptCSVeOStpj0gR31tLiBTNLhDc8QXMlEKFlditFP0eU1Id5v6AvSh+ieOZv+iFI3bFCCaKnr/LKGyQ/0plGygnAxHz72e5CO6iaGUlctM/tHENEkmOQWyNLVRMVd6rxEpNZAOK6CzogsEyA5j23X6mgHb5RDU6sBmdkxaa5go8x9oQfA2Q1JzoFncxYUzKJLCJw/PcHi1zNPDhDOKkJqX7QrW3Y9rwPEfr+QjP3k5DZVXWQlQzJLdhpgqDlf7qvJgg27NS2+05i54nIlVKsDriHVTy144848DxdYWz6eaWnCo/sTTKQ==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYWPR01MB10711.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(38070700021)(261022075727099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K3MyRjczQ0NBejIrMFpDam5BOW1URTI1N1RPeGZNOEJmUGgxemtiYXZ1QmJa?=
 =?utf-8?B?N3d3M3A2c2VGUVg1RDdTSTVlakVIanJyOVVka3hpQzc0VS9vMit3ZmJoamhz?=
 =?utf-8?B?a09YK2dIVEFMWjRsSjZHVTRGR3RBN3FaK0V0T0VmWTRRcUVjcFROYUVBcE9K?=
 =?utf-8?B?MkN2ek04aG5CK2RHYWdMUm5QQ0pOelFReExHd0hVS1RzekI0ZkJRVUpsbER2?=
 =?utf-8?B?VGsyc2ZjWTg0cUxaOGJ4c3FlbEkyMGpsYW9UeU03UWFsVnp6cFRlZnNzNjVX?=
 =?utf-8?B?MzJNVENaeEJsam5VenlLVlNBQ1Y1ZlFYOWRCSzY2MWtTZGZ1ZnJsMW5mWW5T?=
 =?utf-8?B?aVhpTmJJN2lGT3Y4d1RuQjljMGhpYW9POWpydkRNcjhTMlBZWXlhVEZ6RCtp?=
 =?utf-8?B?cC93SU52b3A5Z3VRYkhhVHE4cjZCRnBiZkJlNlpTVWY2OC9SUHZDWDB0dHBj?=
 =?utf-8?B?RTFYMGpabmN0enU3QWpNNmhwc05LY3NES25SSTZFK3FDd1N1ZmNNaU1HcmQ2?=
 =?utf-8?B?LzRUOWtLSURHSzYyK1BGamp2NUpFSG1xV1pGYmZRc3dLOUEvcEJGc3kydURa?=
 =?utf-8?B?dS9xQ1EwNTZjZW5FSzBoWENydnl1S3BmaWdVSWp1T3UzeitBYWVNaDB4bzl3?=
 =?utf-8?B?YXFuZzN3NDFRZ1V2aDVlV1FrVjNURjd4Nk43UDdPUnJDLy9LSU94dWZqODFZ?=
 =?utf-8?B?VlJ2RmY2RGlsNmR4K2VkZHAzNDhGVHZtV29hZjJLS1NNVjNXZmpVMllHZVhZ?=
 =?utf-8?B?UFpNKytWT3FBNlEvQzdFZlNMUFIvTTh3VFZSMi9NNFp0S3U3cEtPeHJnTEJp?=
 =?utf-8?B?VTZVZXhZZlZNUVBJUUJMdTBhWGgyMFgxSkNsZTArWXVJWllkUndhKzRiOVJL?=
 =?utf-8?B?MU40TVdLeGlZWXhzbUh5VjFJaFNlSGdZRmE1Q1QvOVA4MmFKazAyMmFhWUIx?=
 =?utf-8?B?M0lzQnpDWWFXVkY5b29jMXJ0WWN5MThEOGc2Sk41VHErWktkSFhvOFJidmdn?=
 =?utf-8?B?QXp4TElFSWgrZGw2UG9ZNXZEZUNBU1FTZjdXZzZiVHNkaDgzaG9JZ0RZQkM1?=
 =?utf-8?B?NnpnNm9BRUJwUDd1VEoxcG16QlZ6RFJGUHBXSi9qaEpwenNQams4VFJZSVFh?=
 =?utf-8?B?S09BZFQyZTd4ZnpIVWdpL0w5aS9Ld0tkT0dLSkt0VFk1Qk54UVJESEpjdDhM?=
 =?utf-8?B?VXBnTCtSc3Y0RjQ4OFl6MEtNUlgvZHBHZkxYRmsrRk9LdE15dVB0QVNxNkRH?=
 =?utf-8?B?VFJEMFNEOG51cmRURjlQMlJFZlF2NEJyRDdndldhZjBkQjZkTDY1Q204RTJE?=
 =?utf-8?B?SkJMN2pubGduQUFERVNBbW1icU5ubkhyTmkwU1ZlaUl3eDBuU3ozNGVVM29M?=
 =?utf-8?B?eWhubXpsbXNqUnZtWThHRmhBNW9XWjUya09qOW5BNDh4ZXZMMTQ0YmtUK0Jh?=
 =?utf-8?B?a0g3K0R0SkxqenRyNCtZb2x5eVYzSnNHTmZ5WkErQkVJbm5RdWVWdDlta01z?=
 =?utf-8?B?dW5mS3NRUW1CMlVhdlBKdkFJS3RjMllRdlo1TXVlZGkvYWpwUDNjMlYvYkNY?=
 =?utf-8?B?azlVV055eTlzWG1WRklQUHEwZWRsTWg0eEc2R1Z5UHBPMGJ4WitaZktFc3hz?=
 =?utf-8?B?VnIyaWw2YWhqQnJabUl5RWc4MzczV1BWY0w3UVh3bmF4SXVJMUV4amRLaHd4?=
 =?utf-8?B?VHZQdWJQdEQ1dWJQdzRseGNSM1N4ZXVFQXZJNzdHSEk2L1dnRlppN1BWTmhX?=
 =?utf-8?B?a2dSZFZhNVdJODhhY2xtSFJmNmtrQVVCd0dGYndNN2VXOFpWQkRtTjNOM2Vi?=
 =?utf-8?B?YkJZMENTMUJHcE1hcFM4THFxOWVLbDRPcVFMVmdsdW0wdWdkS2l4RmQ0V0Fm?=
 =?utf-8?B?QTdzT1NoUWpzeGdhOThFTHFFZjBVclJJMUJtWk5zQU5QY3NXbTR4VHhaSmFT?=
 =?utf-8?B?QVpPbnExaXpicUtqZlZhQ2lWYmE3NjJUaVFHV2VoVnRTOHAzRzd4Sy9yTUk5?=
 =?utf-8?B?dldTR1Nhc0I4SWxscUZURzJlS0hveUE1NG5WOFpadU1PODdUVHZ1Z25RdXd4?=
 =?utf-8?B?aTFLbHBQSkVZWDFHRktMM1psdFFieGFja1lIdnB4V2pvcFI5UHpEeXVNUVg3?=
 =?utf-8?B?ZTZaQ2MyRzdKL3Y4RVdSaU9qWUVocDBtdVU1cE9YbmZ4Uk5Lc2tiSU04dU5C?=
 =?utf-8?B?RE9LeXMyTHVkbVRmWjBudTRra3hZRjIxSFNWUHZvbzhNeWFLOTU3MEhHeHgw?=
 =?utf-8?B?aGJIZ0Q5eHNuUGdRYU5Xa0lzcndCeDgya1dJS29FWlJnKzNTc3RId2RvUlY4?=
 =?utf-8?B?MmhRUUpmL2R1KzRrRE1wY2pXTDJUTXdHa3RGWnRybnV3Z0h3bU1Ldz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D5736ED3AE3AB54C83742535E4BF97B4@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10711.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 647db42d-68fc-40bb-a225-08df6238efbb
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 03:41:18.8579
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ytimQD+Mk9X+CfPnFB6xXBDIUFGiJsjejGnv62gPXppJMaL3CWFjaI0E6vXfKCVKiTTKI3ajBJlnQn54jgeGFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB8568
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_194125_839632_F4C7ECCD 
X-CRM114-Status: GOOD (  16.27  )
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMi8yNCA1OjMxLCBHaXVsaW8gQmVuZXR0aSB3cm90ZToNCj4gT24gbXVzbCwgbGlt
aXRzLmggY2FuIGRlZmluZSBQQUdFU0laRSBhcyBhbiBpbnRlZ2VyIGNvbnN0YW50LiBJZg0KPiBt
YWtlZHVtcGZpbGUuYyBpbmNsdWRlcyBsaW1pdHMuaCBhZnRlciBtYWtlZHVtcGZpbGUuaCwgUEFH
RVNJWkUoKQ0KPiB0aGVuIHRyaWVzIHRvIGNhbGwgdGhhdCBjb25zdGFudCBhcyBhIGZ1bmN0aW9u
LiBXaGV0aGVyIHRoaXMgaGFwcGVucw0KPiBkZXBlbmRzIG9uIHdoaWNoIGhlYWRlcnMgemxpYi5o
IGluY2x1ZGVzLg0KPg0KPiBJbmNsdWRlIGxpbWl0cy5oIGZpcnN0IGFuZCBkaXNjYXJkIHRoZSBs
aWJjIGRlZmluaXRpb24gYmVmb3JlIGRlZmluaW5nDQo+IFBBR0VTSVpFKCkgZm9yIHRoZSBrZXJu
ZWwgZHVtcC4NCj4NCj4gRml4ZXM6IDhlMTI0MTc0YjYyMyAoIltQQVRDSCB2NF0gRml4IG1heF9t
YXBuciBpc3N1ZSBvbiBzeXN0ZW0gaGFzIG92ZXIgNDQtYml0IGFkZHJlc3NpbmcuIikNCj4gU2ln
bmVkLW9mZi1ieTogR2l1bGlvIEJlbmV0dGkgPGdpdWxpby5iZW5ldHRpQGJlbmV0dGllbmdpbmVl
cmluZy5jb20+DQo+IC0tLQ0KPiAgIG1ha2VkdW1wZmlsZS5oIHwgMiArKw0KPiAgIDEgZmlsZSBj
aGFuZ2VkLCAyIGluc2VydGlvbnMoKykNCj4NCj4gZGlmZiAtLWdpdCBhL21ha2VkdW1wZmlsZS5o
IGIvbWFrZWR1bXBmaWxlLmgNCj4gaW5kZXggNTU1YjIzNi4uYjVjMjQ0YyAxMDA2NDQNCj4gLS0t
IGEvbWFrZWR1bXBmaWxlLmgNCj4gKysrIGIvbWFrZWR1bXBmaWxlLmgNCj4gQEAgLTE2LDYgKzE2
LDcgQEANCj4gICAjaWZuZGVmIF9NQUtFRFVNUEZJTEVfSA0KPiAgICNkZWZpbmUgX01BS0VEVU1Q
RklMRV9IDQo+ICAgDQo+ICsjaW5jbHVkZSA8bGltaXRzLmg+DQo+ICAgI2luY2x1ZGUgPHN0ZGlv
Lmg+DQo+ICAgI2luY2x1ZGUgPHN0ZGxpYi5oPg0KPiAgICNpbmNsdWRlIDxmY250bC5oPg0KPiBA
QCAtMTY5LDYgKzE3MCw3IEBAIHRlc3RfYml0KGludCBuciwgdW5zaWduZWQgbG9uZyBhZGRyKQ0K
PiAgICNkZWZpbmUgUFRPQihYKQkJCSgoKHVuc2lnbmVkIGxvbmcgbG9uZykoWCkpIDw8IFBBR0VT
SElGVCgpKQ0KPiAgICNkZWZpbmUgQlRPUChYKQkJCSgoKHVuc2lnbmVkIGxvbmcgbG9uZykoWCkp
ID4+IFBBR0VTSElGVCgpKQ0KPiAgIA0KPiArI3VuZGVmIFBBR0VTSVpFDQo+ICAgI2RlZmluZSBQ
QUdFU0laRSgpCQkoaW5mby0+cGFnZV9zaXplKQ0KPiAgICNkZWZpbmUgUEFHRVNISUZUKCkJCShp
bmZvLT5wYWdlX3NoaWZ0KQ0KPiAgICNkZWZpbmUgUEFHRU9GRlNFVChYKQkJKCgodW5zaWduZWQg
bG9uZyBsb25nKShYKSkgJiAoUEFHRVNJWkUoKSAtIDENCg0KSGkgR2l1bGlvDQoNClRoYW5rIHlv
dSBmb3IgdGhlIHBhdGNoLiBXZSBhcmUgY3VycmVudGx5IHJldmlld2luZyBpdHMgY29udGVudHMu
DQpQbGVhc2Ugbm90ZSB0aGF0IHdlIHdpbGwgYmUgYWJsZSB0byBwcm92aWRlIGEgcmVzcG9uc2Ug
bmV4dCB5ZWFyLg0KDQpiZXN0IHJlZ2FyZHMsDQpNYXNhDQoNCg0KPiApKQ==

