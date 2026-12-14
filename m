Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430E6606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 05:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ufhdg6GP;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=Jl+O6ME+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jOvZSc229Qa1YKgfPt4xN6PF2SJR9Gb1Ak2ppw/3uU4=; b=Ufhdg6GPJS4/QIOYxv9AC8R+ap
	+juBLQET6JOVXIq4ndu1/v0rZ14zWDINo7Jr5kFkXj1nvB653G7bq0sUtFyKbp0jhISdvZqMTa6YH
	WI+ssTKbUTwSaelrzmCdNz2De+IHkGw791vFEHq9xP5SLlrt35UWoJ9QHjHfMk6Lrn4+zQ5CweulA
	wj6W/yeOuhHH7wu13WztJKk9IcWLXOpuAJdIjiYtm4sjHoNTCbSYRZsj6MMDlv7TTvW7edzpZeiLP
	eaC51KFDSt10izrxoaeljjnffLb6GPumfHyBYw+mSZ0RO6rxg8XgWFjrtjYBQEgF8YVUSpDGHpqLA
	AmPQ/MBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyd8-00000006GHj-0VdX;
	Mon, 14 Dec 2026 05:29:46 +0000
Received: from mail-japaneastazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c405::1] helo=TY3P286CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyd4-00000006GGa-35Kl
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 05:29:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0z9PftQxwVAs05VabBa9xKqp6scGxoAHVRg9aOHqJo8ynAVu4dfEOOp/u4OWh9Htuw/QxjeTuG4LQXG8E74XfrR7g/d5deOGsI86ulwEHig/EIEXe+Fc9wPyGzZk5C3LY4OSEOlY3Jxtk3CViUmOi4LQ+GKR5Z979hLtqHAm1G41b1TramxiWvp99+95+FIMYFudIAmc5oFrVGrf4k3k2py6mwUMXEP8xqgSWJa7WJmAjG6I1pVoNZe32AYxcGggbes/DmnlVHeWwoRk6ABc2VaIl1E/757mJtIMwggQcnw31mLojUXnvKgf92k3d7n0MDG85ARwUsnhIq+6gOrnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jOvZSc229Qa1YKgfPt4xN6PF2SJR9Gb1Ak2ppw/3uU4=;
 b=ZlZrSxIrouJeFl4WYTjPs+/D37LayrhFyh1nQR7KEOsLG3Ap03EWSnXixGkoOw3zvn+9qyzf6/ugvOAW6+Gsq8yik3VdbJpQRW7GW2Q9VsHIeCT+rykTbk32Ipgm8bs7INQT/UCCcCLjRYpvPszkyFkmCz5mwVKo4fZ65FtX/3kcZQ4XFNoR3tRFL5o45vpg1NxZefacv+ZhH/Yl6/YC2SAZ3r/3N6jTCq8h9T5vrekmdnQLG1dAOWH22QYpBJ0Y+NGxWS6mgM5KBZ/prQwFrbsaBezmaZWJ7HrQEr5YXXtPKXPyH0y3INJ4xKi4Tvqf38XYXAQO78hn0putw2COsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jOvZSc229Qa1YKgfPt4xN6PF2SJR9Gb1Ak2ppw/3uU4=;
 b=Jl+O6ME+6i0Vao5kfJ01n2uBDeXQ19RhASecpzLAkd/cX+DovTbyr0TmosE3lC+wuLIuCQ4mUnDCVd8/A7BV+erX1nuiKZH87Z8ora9unIcuAmoU661JnHC9OR7InFgHZ3THuF/ghwOZ9FgQ7ZyNW1ojkw6fJAm3B5EQqHdhwpVSQTJKXDQD0iuD8SS+JK5cI3FfSWIqMytYBwuOwt2mB3ypXUVclUs9AdnBQrGfJ+b4heWQQNOZxrbSnKtcbaebOMF8NPjsWnkEoBXtmAmdwLAqQzdwpfAeIYQnjV7SGufdKRTUEulVvll4hdHCs5dWL/+xeU2/Vv9AlTkz4cCaEA==
Received: from TY1PR01MB10720.jpnprd01.prod.outlook.com
 (2603:1096:400:327::11) by OS9PR01MB967170.jpnprd01.prod.outlook.com
 (2603:1096:604:547::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 05:29:31 +0000
Received: from TY1PR01MB10720.jpnprd01.prod.outlook.com
 ([fe80::d464:f906:b101:6c5b]) by TY1PR01MB10720.jpnprd01.prod.outlook.com
 ([fe80::d464:f906:b101:6c5b%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 05:29:31 +0000
From: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
To: =?utf-8?B?SEFHSU8gS0FaVUhJVE8o6JCp5bC+44CA5LiA5LuBKQ==?=
	<kazuhito.hagio@nec.com>, Coiby Xu <coiby.xu@gmail.com>,
	"kexec@lists.infradead.org" <kexec@lists.infradead.org>
Subject: Re: [PATCH makedumpfile] Fix incorrect-fsf-address error in license
 file
Thread-Topic: [PATCH makedumpfile] Fix incorrect-fsf-address error in license
 file
Thread-Index: AQHdgGo3gSeGEDmdXUOwntO7D+2R6LdcF1MA
Date: Mon, 14 Dec 2026 05:29:31 +0000
Message-ID: <b22954fc-1d74-473b-8d8c-c95bbbd1f5c2@nec.com>
References: <20261118002344.11968-1-coiby.xu@gmail.com>
 <TY1PR01MB10753C9EB7E3ABEE6CD162D97844E2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
In-Reply-To: <TY1PR01MB10753C9EB7E3ABEE6CD162D97844E2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY1PR01MB10720:EE_|OS9PR01MB967170:EE_
x-ms-office365-filtering-correlation-id: 7e309061-8926-4a06-e584-08df59a33b1a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|6133799003|261009223027099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261026140227099003|261102123227099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: BY0wzn1iozOY66uJ6u62IkeMaTAozk7cn/gC2Q5fDwBp3ltnWhL6b7GzJuRoE07btwb/YZAgKCDk0QNH4rRstw4jcVAaowR9xqNrqYsIwrJGXzDv1GT2LOvm8I7nycjLEuvIw4E6FfREgC/KamxXZemnvJ0g3srv44YTJ7ufyNtEIx674wlKGeg+kdeiFx1IZ7gAIOr4za7Q8AlPxK3bwjFaqMqK97yiIteXIB6g0EZqElcqNkcbfJIBl6O+Zu5of66qAnPW1NCG1asOFM1Arz6EqGEPZvqTEtupy4tw0Xn3g0P6JJLZNBylB5o0iHRPztPAMzW6TADTW14DJsBQNVzJStCwevSf0216+f/uJM2eEErKdUM+APOCNvlEFzi8zSc9vGPEWP/ufGKYdghrVLPP6VkA0M5bhFefDArRtQYNNTsrGFQVqFHt4N7Rd2C/zvjdzd6+uyn8ISOTQv74MgqWilU42noUZA90Gk7+tMl7YUS70e6eFKPC96W7DhVTGCAMXaobnKVA9xUx4k1cbJnib9VMjMtmDhljB3/mXv78TEk/KL1c5b1calj6OXJUJw3exvOy8W8jWyyGWfWkRuTdW8hkK9AD/QtZbA8rLIrydusIJ22TSFWhdRh9a1l13donp7bmpcZqoJpwSRAaNbQT9k+f+EikRjQHdp8WQH4K3cJOGuwJ5j5Lnd+ZrLO0
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY1PR01MB10720.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cGNJYml1RU5NSEpZOVEwZisxQU9kK3R4QW96dWhRUG8xRTQxaWJSbE9ZYTRJ?=
 =?utf-8?B?M3NURmllNFBqT2RvYmhnMjQwSy9FeEJJcUNPNzhzK0NSeHpUMm9hZjhpVEhG?=
 =?utf-8?B?a3hlREkxb080RnluUEhTT2VRUXVHWGVudld3QVg4RmxiNDVDRlphOHlmcG9B?=
 =?utf-8?B?M04vY2xEakt5SnltTThCUnUwYkllaHhQa0Rqcm9mY1U4SUhnVXM4WUhkZWZ6?=
 =?utf-8?B?alg2M1J1RjA5STJmZEZwaGlDY3NWaWZTenViZkRFYlFqbC9TdUdHOS9pazBO?=
 =?utf-8?B?WTg1dzFySktPNUFMcUdiSDVtVVpkaldnUTF2bldaeDd0R09pd2hMelRScUpT?=
 =?utf-8?B?ZmpRclRaMDNmM3FLMFM1QXdQZ0ViaHZNOGY2Zm1uVDIrWlAxVE5tZDM2cnFt?=
 =?utf-8?B?c2NhYVR4Ti8wai9GS1dlNmpyVnR5ZTlPV2JDRkxVdWJ6czFtZUdmOU82Q1oz?=
 =?utf-8?B?WFR6akN4dFFPVDdXSzZNbUQzcURrK2JxMmFsaDd0UTZjQUthWnRxOEtnZERa?=
 =?utf-8?B?NEZRL1hhSWhnQ2IwR25xSmVWWXljZ1pJVXg0ZXBNWkhrcmRIUXBGVk9xamNz?=
 =?utf-8?B?RzNEK2hoaWhnS3E4STFsTkxidmZybks2ME4yNTczZVc3Ty9WWVdORGlIN2Fa?=
 =?utf-8?B?eWthRE1uNlhWSktjV2NWL0tZU01sOUxxbTNZa0ZlREVEbDNqRkxiZDVrMnlW?=
 =?utf-8?B?RnBISDhuMTJIT2hMTEhxL0RVTVdhbmlPR2s5YmM1cDQ4ZjJGYmxvRVFhd3dF?=
 =?utf-8?B?SGNMeEJScmI1eWJHV0xwSVlGZ2pocFVQeFBJRXcvSE5WdmhOUkIwZCtMcVd6?=
 =?utf-8?B?VGl3eFUrblFLWUp2SkUrZisrNzRBU1UxWUgyVEtSOXluZkU0bzMrWGFDMHlh?=
 =?utf-8?B?M0NKTW90YlI0RnZFaG9tUEVLVzZNOFpQMWJLU0lZRXNLSGxjcHFTWGJpcE4z?=
 =?utf-8?B?cERkcEhvU3E2VHpIeHBQdkpkTld0Ykw2SklRVEhuZmg0eHJUeVNmdU5LL1hi?=
 =?utf-8?B?clFPektMTVlGQ21XWThXTXVzUk9YL0YvRk9UUU91VFJSVTM1VHJGYU5MSW1M?=
 =?utf-8?B?a09uV0ZkeEVDMHNMcTJSY2FtVjFYMnRham9aanhqTFNiWS8wUkJoZm9vaENq?=
 =?utf-8?B?VEZNNWgvQlp2ZGtqTGFmSExTK2F6dGhpREVaSTltcVRNb09SbVdUaGgvbi9M?=
 =?utf-8?B?aElCZ0dITUdUWi9oSHRYc3RtTnd3MzNadzNPdWpmRjF4MmdjaCtWaEIwZndt?=
 =?utf-8?B?L1Y5aTNiQ0pIckQ1WXNQWnlYbWRVSE0yK0xoUTVOcEdpanp2UUtjUERKTHF6?=
 =?utf-8?B?Z0tGZHNBQ0xWTHd2VFBVNDNGUVZmVFhXMUlUdzhuUFQzUGR1WDlGTlVIUC9x?=
 =?utf-8?B?enJnZC9ydmdFdW42QXJPZFZWQXFTZ2U3cm00dUVwYVB6L1BTRVFzYXZidEdR?=
 =?utf-8?B?QVJNeGw5SHJvQ0pPRDBXLzdWUDJxNUVsMndYVE9MbkdMdkl6QnBHai9FOFAv?=
 =?utf-8?B?ajhNOFhYczlRWXZZSzdrOC9PdmNJSFlLYUMrQmZwRGxKVUNqYTFHbDRvZVIv?=
 =?utf-8?B?VWNjVTFGR3pBWkYyeU11TUNuVEVpeXlaZHhsVFZ2WTVhSnZRVlZQSWNxQ2RO?=
 =?utf-8?B?WTNJZ0NBRUI3djM3SmNMbExuZ0lUR0puRFFzVkhkclkwR2MwRTR5bUF2VDd4?=
 =?utf-8?B?V3lBdGU5WDJjaVhodG4rQk9HYWY1TzVjbmYyaVRYRCtXMit1UzVkeVY1UTN0?=
 =?utf-8?B?V2JKUnBxMTlvS0dsSTB5TWFHVCtJSHJjM0hFdlBkUjZoem53RXd2U09kRHdT?=
 =?utf-8?B?dHJVa0ZzSUY3cFR1VW1HRlZ2dHRKQk1QM3NaaWFiRElKWjBlR2drN3UzeW9H?=
 =?utf-8?B?SFJhZi9UQ1BEVFBhU0dvczNNblhTTmhnUlJGakEwcFdFRXpYT1JVdDByd2dO?=
 =?utf-8?B?WmNKRHVIdU1jVlhxZ0dhT2dkSi9wb3ZLeVdDaHhGWGN2Yk96Q0daSkJ5MHdn?=
 =?utf-8?B?azhHU0l0cys2MkdSQ1ZCa2g0eGpvUVkydGw4RXNFL1JVZE5LN25OK2t2ci95?=
 =?utf-8?B?QlRVcEttQWt4ejNIdjBTNW8wWjA1MGIyN2xJMnlVM0F2aVNUVHhnejNIZ3Nx?=
 =?utf-8?B?NjhXOWpsU3hMMk9xZTNTNkQrY25vcmNjQ0xZZUdobWdlNVhDUGwwcURHMVBs?=
 =?utf-8?B?M3cwanNjbVhxRi95bEpFLzVid2IyTGtkSjlLZUdDLzdyNk1MRzc0cG96eTFX?=
 =?utf-8?B?TGRHU0RrVm5Xc2pCWDRhL1hMSWcwdlIvL2pid3E1MHh1eWkwejNxYUl0ak9r?=
 =?utf-8?B?ZjFMbzdzd0RRV295Z0JBOFNnN1ZtQm1ZOTdlaWtQWjRmZjVxMnRIQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DE9A6627DFFADD498D9228E2D1DF77CF@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY1PR01MB10720.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e309061-8926-4a06-e584-08df59a33b1a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 05:29:31.5653
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: M2fqceI8KAW27CPvYcSpj3P0nvc48+Jf9hD80fCcnUHCtoBzV/26R98DqauSV9/2hmr11RrqtgkWMQnN+59bIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB967170
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_212943_000372_05210BF8 
X-CRM114-Status: GOOD (  11.77  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjAyNi8xMS8zMCAxMDoyOSwgSEFHSU8gS0FaVUhJVE8o6JCp5bC+IOS4gOS7gSkgd3JvdGU6
DQo+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPj4gRnJvbToga2V4ZWMgPGtleGVjLWJv
dW5jZXNAbGlzdHMuaW5mcmFkZWFkLm9yZz4gT24gQmVoYWxmIE9mIENvaWJ5IFh1DQo+PiBTZW50
OiBXZWRuZXNkYXksIE5vdmVtYmVyIDE4LCAyMDI2IDk6MjQgQU0NCj4+IFRvOiBrZXhlY0BsaXN0
cy5pbmZyYWRlYWQub3JnDQo+PiBDYzogWUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WF
iSkgPG0teWFtYXpha2kyQG5lYy5jb20+DQo+PiBTdWJqZWN0OiBbUEFUQ0ggbWFrZWR1bXBmaWxl
XSBGaXggaW5jb3JyZWN0LWZzZi1hZGRyZXNzIGVycm9yIGluIGxpY2Vuc2UgZmlsZQ0KPj4NCj4+
IHJwbWxpbnQgcmVwb3J0cyB0aGUgZm9sbG93aW5nIGVycm9yLA0KPj4gICAgICAjIHJwbWxpbnQg
LXYgbWFrZWR1bXBmaWxlLTEuOC4wLTEuZmM0Ni54ODZfNjQucnBtDQo+Pg0KPj4gICAgICBtYWtl
ZHVtcGZpbGUueDg2XzY0OiBFOiBpbmNvcnJlY3QtZnNmLWFkZHJlc3MgL3Vzci9zaGFyZS9saWNl
bnNlcy9tYWtlZHVtcGZpbGUvQ09QWUlORw0KPj4gICAgICBUaGUgRnJlZSBTb2Z0d2FyZSBGb3Vu
ZGF0aW9uIGFkZHJlc3MgaW4gdGhpcyBmaWxlIHNlZW1zIHRvIGJlIG91dGRhdGVkIG9yDQo+PiAg
ICAgIG1pc3NwZWxsZWQuIEFzayB1cHN0cmVhbSB0byB1cGRhdGUgdGhlIGFkZHJlc3MsIG9yIGlm
IHRoaXMgaXMgYSBsaWNlbnNlIGZpbGUsDQo+PiAgICAgIHBvc3NpYmx5IHRoZSBlbnRpcmUgZmls
ZSB3aXRoIGEgbmV3IGNvcHkgYXZhaWxhYmxlIGZyb20gdGhlIEZTRi4NCj4+DQo+PiBVcGRhdGUg
Q09QWUlORyB0byBsYXRlc3QNCj4+IGh0dHBzOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvb2xkLWxp
Y2Vuc2VzL2dwbC0yLjAudHh0DQo+PiB0byBmaXggdGhpcyBlcnJvci4NCj4+DQo+PiBTaWduZWQt
b2ZmLWJ5OiBDb2lieSBYdSA8Y29pYnkueHVAZ21haWwuY29tPg0KPiBIaSBDb2lieSwgc29ycnkg
Zm9yIHRoZSBkZWxheS4NCj4NCj4gQWNrZWQtYnk6IEthenVoaXRvIEhhZ2lvIDxrYXp1aGl0by5o
YWdpb0BuZWMuY29tPg0KPg0KPiBUaGFua3MsDQo+IEthenUNCkhpIExpdSwNCg0KVGhhbmtzIGZv
ciB0aGUgcGF0Y2guDQpJIGFwcGxpZWQgdGhpcy4NCg0KQWNrZWQtYnk6ICBZQU1BWkFLSSBNYXNh
bWl0c3UgPG0teWFtYXpha2kyQG5lYy5jb20+DQoNCmh0dHBzOi8vZ2l0aHViLmNvbS9tYWtlZHVt
cGZpbGUvbWFrZWR1bXBmaWxlL2NvbW1pdC8zZGUxNjJhOTgzMWIxNWI1MmJlM2U5YmIyZjViYzll
MDBlZDVhM2RkDQoNCkJlc3QgcmVnYXJkcywNCk1hc2ENCg==

