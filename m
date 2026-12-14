Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1212606A327
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 12:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AjSwoAnl;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=ErgHxhSU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SN2sQMMSLyFq8q+i3xBix2dctMVKHtjreJ/1ds0azpM=; b=AjSwoAnl4OaLV7RnQ1sYbTUZs0
	4q3VNR5r3bjQD2D3V52xW0vX1lA13DFaZb8iof0kHLoFuTtleVziybO47Q22lO8bHzCQRGMc8YsRO
	vAT8OXNzmfYGiu4/AvP+P+GsN2nigNksGC1TqKYb/WdbbZ8uqZoqGG0Vqg8ty7kleQK38gXleHI2m
	AEN2kfKLSjvUggPEt41hns3VUouTh00j0pMl/jvHNkgnX5G3BvqmTcJE0vIM6X6QeLZe6VhXLml3h
	UZBKXadloO5IqvfE04cj8P1xryjJ/Oak2IS1vJ3MUQlsRutL1IOiB568IAsUL8xc86MsEBSm0WvR9
	TPdzmHdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Ks-00000007VdE-3BTV;
	Mon, 14 Dec 2026 12:39:22 +0000
Received: from mail-japaneastazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c405::1] helo=TY3P286CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Ko-00000007Vcd-3XDd
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 12:39:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wQh7ffkMdRkQV84mh1+STHFK0zrvKWMT1FpYZfyOmz3baqLQigw+cdiOmG2b0k/xx6mNBsyoBnjOxFc3DmPBziylPSk/JJ2tHkN1+mvhE/Ufm9eor3YSpLtys60vOQEhf9Jk9xxyhkbmNRfgjjQcR+1i3sA34P68zOH9wdyGDTij77qvri+MINL9cV4LGim6kU7D9KHRWREHacL+5RoClYllVxcldbZxjpYeTNLH1cmYEDBc+tfs7SHDZBo6Wrkkj/n+lqFJVTUg3F/qh7ei+nb0i133dVaLdN+wnKmuTdnlYoBVMyrcG/tPAR+ms6H7lD03pTAPNmxhSVHmSimFng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SN2sQMMSLyFq8q+i3xBix2dctMVKHtjreJ/1ds0azpM=;
 b=Fk7tcI5ADZsGgRRi5uv+dcK556aJQfG97UfAaCSNVsqXpEndAXzgtcwCwj/uC3wIPVwEpJ5neqDHyMcg6Ln5gj/unzsk7U4domksfY2fa2D76asC4gG5OV1kC5IYoaKjYuk9JL1QOcSs/93z79eEJ9agFIl+VehhwPi4T6TNbgdVsPh3/RqbjcBtp55MU+VzArxw2D1MG6RVu50ltQd8jQqfHPBXl6UUA/xLymSj7ac0VdN4Wlek+K1rKBFf1FFKFOgRBQKVQmUdhiSpgusgUVZrt9ZRal4dmElvllSFZPi/tNb41uEc5Dwj1PM/15u+o0b3gRJzSTLKYkjPu/Staw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SN2sQMMSLyFq8q+i3xBix2dctMVKHtjreJ/1ds0azpM=;
 b=ErgHxhSUn1XFtAMBKil9Pz39Of/aqIVYYdzgZaBBtYssXxQEuaSBZZNu9m/w/+aMku06IpOQ7uhs0Rp+MRT5CCRYB+DhLcFqNsCf7Mixjt7IU/sOpIJOAWJ5jNv5AF0P5ZyOARUPzM+cnrURN9B8aAlJEMFa+r30xOzxwsqM25P/rlRfoUBVcn1Bi/tKT64fydUjStVJDqpGtLGUhqt1c3nlRdtkZG7AJVse0vy2CsX6JOiT0fN3SuUW2ng9Y0/mWOHfVBehTAj28z+Gal/EWqoMW/d1P6g+e4XvinoPRpxhtlvRAmaGwhbrIo/T9dxY/n9OQFg29cI2Zn661PqFGg==
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 (2603:1096:400:2a7::12) by OS3PR01MB8795.jpnprd01.prod.outlook.com
 (2603:1096:604:152::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 12:39:10 +0000
Received: from TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe]) by TYWPR01MB10711.jpnprd01.prod.outlook.com
 ([fe80::16e1:c5df:9592:ccbe%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:39:10 +0000
From: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
To: =?utf-8?B?SEFHSU8gS0FaVUhJVE8o6JCp5bC+44CA5LiA5LuBKQ==?=
	<kazuhito.hagio@nec.com>, Yenda Li <yuandali@meta.com>,
	"kexec@lists.infradead.org" <kexec@lists.infradead.org>
CC: Tao Liu <ltao@redhat.com>
Subject: Re: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Topic: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Index: AQHdcIC1cuvqLmFU2kmEOM30ZfyRH7dJSseAgBNkJgA=
Date: Mon, 14 Dec 2026 12:39:10 +0000
Message-ID: <d654b975-3389-41be-9f62-e30b451399c0@nec.com>
References: <20261109192811.1367226-1-yuandali@meta.com>
 <TY1PR01MB10753701AE45129EF604903AA844C2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
In-Reply-To: <TY1PR01MB10753701AE45129EF604903AA844C2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYWPR01MB10711:EE_|OS3PR01MB8795:EE_
x-ms-office365-filtering-correlation-id: 857f092d-f289-4440-10c1-08df59df408a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|5023799004|11063799006|4143699003|261009223027099003|6133799003|3023799007|38070700021|22082099003|18002099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: 9ckrQrjkcSF3z5RxMIKLuTEX2uZIWklT4LBnlDSRYNkg50BWXbaPslMi1S60N07yn1lnrxOjeztyCqNGWFXkU6akNyzUg9b46BW+eas2UAQIxY7ru2ZagiMoYHK0frGva+poA3vj6Q2ZDn9s1Nzl0OPa8GiqkXDC98dTRGxWnskABPbCAk943+yufUIK3ERRHSrnsg8hTY8HxqBtF0Cyy8+lSTSoyrkLWe0wf/vaKTZyp6Ab/BAYpA87UYsKDSmM9CJd5cqAxdh/lyn8fpJz8QIA5dHjIjNlNVfl9q03FpS94xO70ckF7lCROffh8OxRsZqFjf8etMKAxoQlCG1I5IeYn/St1Hf8SyFedyj64DsbT26id1ukqKtXg/z/OGs5O0KmjPUxVtLHfIZ17gz236j5+QQIMEknl9yayPW0OrfLDu/dk7NskMs4VOapZZMtG+cZvxyz2NUZacYaWzrLyspenGrTwKVDdGBjyEOcdOuoWkb0ckYyujh/1cOVBJgVGqTwfT6mcBLl37AF4O0tiw0mxWiOd7oR5T0snn+pJ8JgrxbJ9ofpypVKAnO+qqdLVRT8KwN9poUI/z2zjyK6dr5BA3Kf+yStsHm5BtEHbFfAE+Z9nXLTna6ESnz0l4vfNByJSw4D4xNviuXJdP5A9VrJGmYRea4EjHFEwjEhVYQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYWPR01MB10711.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YkFDTDZhcjNleWxIUW9IVkk3OVYwbkcrMHBuSkhLUUVSakZxb2ViS2Vwa3hX?=
 =?utf-8?B?ZnB5WHM1YXI0dFl5UHFlTTcrNHJsRlBod0pXMlNFdWQ2aHF2QzZjeWVYYUYw?=
 =?utf-8?B?QnpWQksxQVE0Mk5HVjlKUFgyUjh0OEtISXhsbE1XSS8rLzNFS09TZ3R4SWNH?=
 =?utf-8?B?V2oyRVNlbitWNFJKZXZGV3B2TmswN1VONEIzbUlYMmZlWDdYd012S3czcVZZ?=
 =?utf-8?B?TkZYZXI4SmJ1L3ZPZHlNTW5JMm9yMHB3SFBMZFdNdlA1aHpQVGFmL0VLS3p6?=
 =?utf-8?B?THhSRXM4eDBqS0d4a0pqcmVTS1hGTmdoODVxV1FIalg4aUxlOHBLWmsyRTcv?=
 =?utf-8?B?ZDAzMGdHNlFjT3U5YjREdTlYVmtvbTNZYnZRQ3kzQldWdUpRSEJCbE5hZHZL?=
 =?utf-8?B?TGpwODR5OGswcHRnUi9TcDdhTmswZXY0R0RPYmhTYWhydDRwU0VpcDdpS2du?=
 =?utf-8?B?YWJxazNvMWRFcGZ6aXJ4V2RTak1pbXdtazNIdnhnb3ZpQUV6Zzd5OWVCdWVU?=
 =?utf-8?B?QVhjQXNMdEtpNFdITEllb0xmSGZsQ2J6ayt6NzY2ZHg3MFlIZm1qL3p0RHVp?=
 =?utf-8?B?Wk8zRXN4MVd0ZFcvVFcvT2JiR2NpUmtycjNKZW5iOWhBcFZUYU9wSDJaZXpv?=
 =?utf-8?B?L2ErNDEzaGRrWWRteS90eHd4QldLYSt1Q0lsVGpMYTloOFJhV21ONzBEWDFJ?=
 =?utf-8?B?VWJUd3gxdU5Wb1hFN29XWm9mRThlbC82R0w0ZmdYWFlMeVkxRXgycXNFNDRZ?=
 =?utf-8?B?YWl0U3NBN0IyN3JyQ2F2bFAwVkdwNzlRN0V6bmE4RzBZME9aeGlUN016VnE1?=
 =?utf-8?B?c0tvck1KOFI5WnVMVURpeGppYU9JdGRBa1pCU1BQYUpROG41U3c0UzJOem1t?=
 =?utf-8?B?NXFINkliYjdJYXE4TzlIeXRhdGw1ZXdQTjdqMVZWQ3JUODRJVDlKbWxnK3Fm?=
 =?utf-8?B?SldOMHFEVFF0YW5YSUpsRGN4RFpzZFlTbzZNSWhjb20zc0hUb0ZQTGFSbCt1?=
 =?utf-8?B?c3htS1pnMGdVZ2o2SExIM0U0dGlMOFpaL2xzdFQ3a3RITU5hV3BtTXVqYi9V?=
 =?utf-8?B?NDNwQlppUUVDN0p4RS9QSXMwK1VhUG1UdFNZYWJiMm9YNkN6ckV2cnhySXly?=
 =?utf-8?B?c2U5eS9WTWM2NmltamZQZzJHSlh6ZU9FRnU4RmtCcUZhWmVVM0ZkS3BrclFw?=
 =?utf-8?B?eHd2MDFrbEY4NDhWSzRJZDlvZFAwK1NidmU3RndkVUwvVExmekdCbzhtbklT?=
 =?utf-8?B?WjVIbjZYdDVqY0JTemI5VnkwNXg5V0xRSW81RHYzWHJ5MWlNR0ZiQS9EeFRy?=
 =?utf-8?B?TE5nUlZENkVvZHkvWGFwSEdzbjRMN3VRSDhmeXVaWTJJb25BbzJ4Z2Z6TmND?=
 =?utf-8?B?b2wwL0xpN0pxclYrWHRxc1NQZEI2TjhPTDZ6VHJVZWE5QTRzNGhuUkdaN2x0?=
 =?utf-8?B?MWpjNkZhOTZFUjRxMkhUQUdVS3NkSEh6YUlsZGQ3bms5ZlRQbGtFaHJVSjRI?=
 =?utf-8?B?Qy9xUVdFS2NVYTdlTTQvcmU2TkMrV1ROSDhTVEtOWjRwa0xtVEJXQ2hpSFR5?=
 =?utf-8?B?V2xHRXk2ZEhCS3NjWGo2SUZsUW1rN3QvRG1lMXhsWGd5RFcxNWRwSncvN0ZD?=
 =?utf-8?B?QUVCUkdEL2xuUFh6amJuK3FRMy9PajFQVm5aSTFCTkY1Wm1JeGY2ZlVUY0t4?=
 =?utf-8?B?THRmUnRXam1HUEFZWmwwNzdJNWVlQUplOUtDaTQwaWkwQWs2YmJTVnV1VCtX?=
 =?utf-8?B?eXpJbzMyL29NOFdzdzh3UzJqc2JVRmFDSi9JVW5Ia2d2TEc5NThxT1JtSEdn?=
 =?utf-8?B?dHpVZENtZWpvRENJNGtYUGdyeEdSaVFkS0hsMHdFcGNIcE1FM2ZiRE5WU1dw?=
 =?utf-8?B?azMrcFVWQ003VlovVzJMM3VzUHF0Sk1OWVBManNZbFc5UlRsUXMrNkY0QTFP?=
 =?utf-8?B?bHpmUEJIZmtJc1R6aHJkWmJJdFlYd2syakJyKytSY2dETG1PVnAwNWhqcDE2?=
 =?utf-8?B?czBYSUVWWHVyRm50eTZEc2pjOHRuRm9KenBxdXNvd01pRENhNHlhTit6ZG1z?=
 =?utf-8?B?NG1WTTJSOGFVaXNKNXBrTmdvMnhtc2dHbk5aQ24yV1JRV3hhcVYxQTZhcHk5?=
 =?utf-8?B?a29FakRjZk5aR2pBekxMTUsxRjQ2ekFFb2cvSm1HNlRPamI0NWo3VE9YckpD?=
 =?utf-8?B?bFoyYjN6eG9jSGdvS0kyVGhxWWN6YU5rK3hpdUZuMGR3cVluZ0NUZVJmaGQ0?=
 =?utf-8?B?aVFKY0VTRkdqU3g5U2g2R0tLN2FEWk8vRHBYamJSUjEyM1NRWWI3dUNySXJT?=
 =?utf-8?B?L094NWV3TEZsbnFxZnRpSmY5RjZRMU0rVk9ZenJTaDdrOFhBSUZXZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DA367F9F432FE2459BFC91B9C69F4C83@jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYWPR01MB10711.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 857f092d-f289-4440-10c1-08df59df408a
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 12:39:10.4902
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BsvSDu4MGkulk6oTEaC7rDJ5DEN+z3/XIg5RaOrJ6U6PGaeWweufPVEUyBbS3vh3mHQZNZBGkr16XRP66VXHCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8795
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043919_107562_06B0106F 
X-CRM114-Status: GOOD (  17.44  )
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

T24gMjAyNi8xMi8wMiAxMzozMCwgSEFHSU8gS0FaVUhJVE8o6JCp5bC+IOS4gOS7gSkgd3JvdGU6
DQo+PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPj4gV2hlbiB0aGUgYml0bWFwcyBhcmUg
ZmlsZS1iYWNrZWQgKG5vbi1jeWNsaWMgbW9kZSwgZS5nLiB3aXRoDQo+PiAtLXdvcmstZGlyKSwg
ZXhjbHVkZV96ZXJvX3BhZ2VzX2N5Y2xpYygpIGNhbGxzIHN5bmNfMm5kX2JpdG1hcCgpIGZvcg0K
Pj4gZXZlcnkgcGZuIGluIGEgUFRfTE9BRCBzZWdtZW50IGJlZm9yZSBpc19kdW1wYWJsZSgpLiAg
RWFjaCBjYWxsIGRvZXMgYW4NCj4+IGxzZWVrKCkgYW5kIGEgNCBLaUIgd3JpdGUoKSBvZiB0aGUg
Y3VycmVudCBiaXRtYXAgYmxvY2ssIGV2ZW4gd2hlbiB0aGUNCj4+IGJsb2NrIGhhcyBub3QgY2hh
bmdlZC4gIENyZWF0aW5nIGFuIEVMRiBkdW1wIHdpdGggemVyby1wYWdlIGV4Y2x1c2lvbg0KPj4g
dGhlcmVmb3JlIG1ha2VzIG9uZSA0IEtpQiB3cml0ZSgpIHBlciBwYWdlIG9mIG1lbW9yeTogYWJv
dXQgMjY4IG1pbGxpb24NCj4+IHdyaXRlKCkgY2FsbHMsIDEgVGlCIGluIHRvdGFsLCBvbiBhIDEg
VGlCIG1hY2hpbmUuDQo+Pg0KPj4gVGhlIHN5bmMgaXMgb25seSBuZWVkZWQgd2hlbiBpc19kdW1w
YWJsZV9maWxlKCkgaXMgYWJvdXQgdG8gbG9hZCBhDQo+PiBkaWZmZXJlbnQgYmxvY2sgaW50byB0
aGUgc2hhcmVkIGJ1ZmZlciwgd2hpY2ggd291bGQgb3RoZXJ3aXNlIGRyb3AgdGhlDQo+PiBiaXRz
IGNsZWFyZWQgYnkgY2xlYXJfYml0X29uXzJuZF9iaXRtYXAoKSBpbiB0aGUgY3VycmVudCBibG9j
ay4gIFVzZQ0KPj4gdGhlIGNvbmRpdGlvbiBpc19kdW1wYWJsZV9maWxlKCkgaXRzZWxmIHVzZXMg
dG8gZGVjaWRlIHRvIHJlbG9hZCwgYW5kDQo+PiBzeW5jIG9ubHkgdGhlbi4gIFRoZSBsYXN0IGRp
cnR5IGJsb2NrIGlzIHN0aWxsIHdyaXR0ZW4gYnkgdGhlDQo+PiBzeW5jXzJuZF9iaXRtYXAoKSBj
YWxsIHRoYXQgZm9sbG93cyBleGNsdWRlX3plcm9fcGFnZXNfY3ljbGljKCkgaW4NCj4+IGNyZWF0
ZV8ybmRfYml0bWFwKCkuDQo+Pg0KPj4gTWVhc3VyZWQgb24gYSAyIEdpQiB4ODZfNjQgZ3Vlc3Qg
aW1hZ2Ugd2l0aA0KPj4gIi1FIC0tbWVzc2FnZS1sZXZlbCAzMSAtZCAzMSAtLXdvcmstZGlyPURJ
UiIgKGJpdG1hcCBmaWxlIG9uIGJ0cmZzLA0KPj4gd2FybSBwYWdlIGNhY2hlKSwgbWVkaWFuIG9m
IDEwIHJ1bnMgZWFjaDoNCj4+DQo+PiAgICAgICAgICAgICAgICAgICAgICAgICAgICBiZWZvcmUg
ICAgICAgIGFmdGVyDQo+PiAgICB3YWxsIHRpbWUgICAgICAgICAgICAgICA1NTIgbXMgICAgICAg
IDEwMCBtcw0KPj4gICAgd3JpdGUoKSB0byBiaXRtYXAgZmlsZSAgNTI0LDM1MyAgICAgICA4MQ0K
Pj4gICAga2VybmVsIGluc3RydWN0aW9ucyAgICAgMy43MUcgICAgICAgICAwLjI3Rw0KPj4NCj4+
IFRoZSBkdW1wIGZpbGUgYW5kIHRoZSBmaW5hbCBiaXRtYXAgd2VyZSBieXRlLWlkZW50aWNhbCBi
ZWZvcmUgYW5kDQo+PiBhZnRlci4NCj4+DQo+PiBPbiBhIDI1NiBHaUIgQU1EIEVQWUMgc2VydmVy
LCBpbiB0aGUga2R1bXAga2VybmVsIHdpdGggNCBDUFVzIGFuZCB0aGUNCj4+IHNhbWUgb3B0aW9u
cywgbWFrZWR1bXBmaWxlIHRvb2sgMjIuNyBzIGluc3RlYWQgb2YgOTkuNSBzLCBhbmQgdGhlDQo+
PiB6ZXJvLXBhZ2UgcGFzcyB0b29rIDIuMSBzIGluc3RlYWQgb2YgNzUuOSBzLiAgVGhlc2Ugd2Vy
ZSB0d28gZGlmZmVyZW50DQo+PiBjcmFzaGVzIG9mIHRoZSBzYW1lIG1hY2hpbmUsIHdpdGggbWFr
ZWR1bXBmaWxlIDEuNy45IGJlZm9yZSBhbmQgYWZ0ZXINCj4+IGFwcGx5aW5nIHRoaXMgY2hhbmdl
OyB0aGUgZnVuY3Rpb24gaXMgaWRlbnRpY2FsIGluIDEuOC4wLg0KPj4NCj4+IER1bXBzIHRoYXQg
a2VlcCB0aGUgYml0bWFwcyBpbiBtZW1vcnkgKGN5Y2xpYyBtb2RlKSBhbmQgdGhlDQo+PiBrZHVt
cC1jb21wcmVzc2VkIGZvcm1hdHMgYXJlIG5vdCBhZmZlY3RlZC4NCj4+DQo+PiBUaGUgcHJvYmxl
bSB3YXMgZm91bmQsIGFuZCB0aGlzIGNoYW5nZSBkcmFmdGVkLCB3aXRoIHRoZSBoZWxwIG9mIGFu
IEFJDQo+PiBjb2RpbmcgYXNzaXN0YW50IChDbGF1ZGUgQ29kZSksIHdoaWNoIHByb2ZpbGVkIG1h
a2VkdW1wZmlsZSB3aXRoIHBlcmYNCj4+IGFuZCBzdHJhY2UgYW5kIHByb3Bvc2VkIHRoZSBmaXgu
ICBJIHJldmlld2VkIHRoZSBjaGFuZ2UgYW5kIHRlc3RlZCBpdA0KPj4gYXMgZGVzY3JpYmVkIGFi
b3ZlLg0KPj4NCj4+IEZpeGVzOiA2NzlhODE4Zjc3MTYgKCJbUEFUQ0ggMDcvMTNdIEludGVncmF0
ZSBmaWx0ZXJpbmcgcHJvY2VzcyBmb3IgRUxGIHBhdGguIikNCj4+IFNpZ25lZC1vZmYtYnk6IFll
bmRhIExpIDx5dWFuZGFsaUBtZXRhLmNvbT4NCj4gVGhhbmsgeW91IGZvciB0aGUgaW1wcm92ZW1l
bnQuICBUaGUgcGF0Y2ggbG9va3MgZ29vZCB0byBtZS4NCj4NCj4gQWNrZWQtYnk6IEthenVoaXRv
IEhhZ2lvIDxrYXp1aGl0by5oYWdpb0BuZWMuY29tPg0KPg0KPiBUaGFua3MsDQo+IEthenUNCg0K
SGkgLFllbmRhDQoNClRoYW5rcyBmb3IgeW91ciBwYXRjaC4gSSBjaGVja2VkIGl0IHRob3JvdWdo
bHksDQphbmQgdGhlcmUgd2VyZSBubyBpc3N1ZXMuIFRoaXMgcGF0Y2ggaGFzIGJlZW4gYXBwbGll
ZC4NCg0KaHR0cHM6Ly9naXRodWIuY29tL21ha2VkdW1wZmlsZS9tYWtlZHVtcGZpbGUvY29tbWl0
L2MyYjRiOGI4MWNhMTZmYTMwZTYxNDE0YjZhNjM0ZGNhNzZiNDUyOWQNCg0KQWNrZWQtYnk6IFlB
TUFaQUtJIE1hc2FtaXRzdSA8bS15YW1hemFraTJAbmVjLmNvbT4NCg0KQmVzdCByZWdhcmRzLA0K
TWFzYQ0K

