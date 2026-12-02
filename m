Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45615606A31A
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 04:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X1erDQ0T;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=gHQchwoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVBkZfD/N19K320q2SOWKs4O7m9GqRKj3i3ExHHBiQQ=; b=X1erDQ0TRYgzYHXaYcLRKWNHHX
	h8+LtkcmiRQbbSklhEUfWlCGCtoUUxgRlfwSJZo6/NOo+61a+wOvibpBnJf3991FGL9nVjz/DGvAZ
	JOOK2u6qr+jKkAx99zbeQXoTqCFaeo48vzs257Y0qAA2fSKdl4zPNvphBgUN9mUboJBoUmEvL841a
	ltcDoO/c9VSyzad5+TSz/HdlCDDoLknazG1OX67MeyhAnYJZ1EU4NiJ6KEPB3/2s1jxn60epeXUUE
	mX4gOsJ3Wu0nZzN8vAji6rEqeqkPSmLWOuazuI0APpIRx8pm219EMixF5w8xXunGvQCCYy9T7GxTH
	wHgmZVmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbzd-0000000ABsk-47Fy;
	Wed, 02 Dec 2026 04:30:57 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbza-0000000ABrq-0Ab9
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 04:30:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zlyltf9WNINuFWaoGhYsEQIsVKgH3Jsl8+hgUUQ/bGx0WGcV3WUywnV+P6+eyELgUMHkna3mFzUAgUZn5AkCNeG85lsfrGz1sxc3Af6sS8B8pe3wkqgSUy0CSHV4er6CfqhvnXIDxl4vcFAkKp217SiRLb6uprpHdpElDI6aXRvC6OV8/6kwQT+4C/VxgSngDtWv+ewRFG/5lG69BlHH5BAE4bHJLIPFZmS7MY8dEeDwTIKBa9FbJFajaQjZebOjVQCLls7+ey0LZONySbU1CU9vDtH9sW8Kj0bVW1bno8k2woY+I/QDB4JXro+uyoT3c8XgCdS4GogYvclXL/7XSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nVBkZfD/N19K320q2SOWKs4O7m9GqRKj3i3ExHHBiQQ=;
 b=drapTc5roddF45stvTbxRKvZRh/Ax1aHTWAiL0DOQzKTKKHDMbmNNtOkw37FgRvq3BUIsMAmlmI0wFmQg5tj2S4vNKCyruIJjHfDpwVgAFdvsZ7Sm9kINgew7lnTkdHXs5Aum1ZCFRQhlOvMaTe8Y1/1+zJN689lFzNdpJ86igVT6m0WNbzovPaY4BUbq/a4w+nymgtxUkJN3ofNF/fN71Xb+/IhRGVJG2HGcYtR2KPT2D9gKN83sJJ6GSexuWft6C46oS305MhUuoprkvCVPgfrfZy2DQuHS8pd0hsZ7VNYTCIs7v6U8QyrAbvSTkvo9FaQHMTYbu2CmZDnAhVSCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nVBkZfD/N19K320q2SOWKs4O7m9GqRKj3i3ExHHBiQQ=;
 b=gHQchwoL2wlj3gXNE7yBeZuv8vLk03vdvBVE1L4uREbmcrgbVdYkbxxkBm7HVt5T6UlUQ+xVxhDWoN1nbQ29rhGjF9waWM2+Avuc8s5qFwZ4ZLTeyHh8HtYTa5h7eEgRTJmpZJQXLzoxXORZUzLa+LY1uNruf5uuP6d6ueqTNdMtTWjQyNcrYuWy7/RfKw8y+2b3G5jvnNkX1oXAl6RFHNqEC32VmBy4Rl175YHWYHaA8n2Z30h0kWpImF0151DnsUva04VeLO5EIDkwCoDxUsmG6bUL3bV3R5NSg+F+Ey+ZJd7blHahDUPVNe7mlWVWRdQfXyLBKLJyUeDvH+FyLg==
Received: from TY1PR01MB10753.jpnprd01.prod.outlook.com
 (2603:1096:400:322::11) by OSCPR01MB14900.jpnprd01.prod.outlook.com
 (2603:1096:604:3a8::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:30:44 +0000
Received: from TY1PR01MB10753.jpnprd01.prod.outlook.com
 ([fe80::2a66:6d54:28:11]) by TY1PR01MB10753.jpnprd01.prod.outlook.com
 ([fe80::2a66:6d54:28:11%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:30:44 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: Yenda Li <yuandali@meta.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>
CC: =?iso-2022-jp?B?WUFNQVpBS0kgTUFTQU1JVFNVKBskQjszOmohIT8/OHcbKEIp?=
	<m-yamazaki2@nec.com>, Tao Liu <ltao@redhat.com>
Subject: RE: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Topic: [PATCH makedumpfile] Avoid a bitmap write per page in
 exclude_zero_pages_cyclic()
Thread-Index: AQHdcIC2FkMkE0PE1UCPxlOtrU2wKbdJRXmw
Date: Wed, 2 Dec 2026 04:30:43 +0000
Message-ID: <TY1PR01MB10753701AE45129EF604903AA844C2@TY1PR01MB10753.jpnprd01.prod.outlook.com>
References: <20261109192811.1367226-1-yuandali@meta.com>
In-Reply-To: <20261109192811.1367226-1-yuandali@meta.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY1PR01MB10753:EE_|OSCPR01MB14900:EE_
x-ms-office365-filtering-correlation-id: ee4cf6ba-bdba-4e46-76cb-08df502d0787
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|6049299003|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|3023799007|4053099003|56012099006|10067099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261022115727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: h5BjFT+uFNrip59Wij92eHecDxYSAV6wEHC6dOD5kByslIwTcAoNXyJ5xNFdbScD5gM+qzgQZnoU0ddZBwFg8jcDeiixZjC+9b+3GT/DlTY8CDIyCa7AwkfccDhcce2WyA2qAdO2ThmUztMbGnyjOxs/dkh9xKg1WtlHOhPBqSa3w/73pq26Nr9ryc0M77f0hcXTsyuKbOdkY4BkHx2JXrI+vtlYou52TKYcQnq+2pibyekwSrzyvmD3CbcHCcR+O1nGnfplf0om27nRfJ11okHtE9+FCMdi6RSAesx7WZNd7JuWAR17hVVc12PRQpriCfjT7mHou3w6kuNtfwZz1nDhGPc6Nu+EOdhYyLlCvUd+Y7rxmB4o+mXjnljvaCAVpcohG2dKySq69gEzYPWqzPJEiBjj6DukkKJ3/bmrsM6A5BdTE6AOAvhZipaIlolEOxnlgFD3C5LVj5wT14ivbSZLowL5+TpJEurMPxKWxuX/tYkueUD4rcRZujdFdp08u+FerASZwTWm+EXzgmaXuEEjGOv3BsXxRXA9AFiLrd47JGIa3t9h7YjHGxTGgX2RMbQjUhLabf2xfJLF1PHuTMPUcaiZ69nBhRZJ/Natx3CWGJBgT958LtSMYZgpNE1+/KJc7JbmtF5VGPtvz3d9j6z8BsBi8wxs2ssqRODjIXr7fcFXHdbYnTjDd+FsxeZUjIfIRrhJxdg+avCICS/UsDnbOVaLpvpquKxql6w6shM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY1PR01MB10753.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(6049299003)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(4053099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261022115727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?WnhKTXllOVIzTlVyeTlVSmJ1N1FMMGNTQmZ3VGZsaVVXczJTcEsxZUZJ?=
 =?iso-2022-jp?B?MC9IZ3hNRHpkWVdUdjRRNG9ubGMyVVBFeStrck5uVE9yb0Jpbmpmcldw?=
 =?iso-2022-jp?B?eVJlODkvZGZ0b2lISHgwaVhnaXNLRktSQ29FSVRoYUp2MjdyN1UwMW5U?=
 =?iso-2022-jp?B?ZU1WVHU0Nk1FendYdWY3aE9mTmNVVzFMZ3I4OGhnSW9BNFBUcXdaVEZQ?=
 =?iso-2022-jp?B?OWY0Zy9qR1dpazEzZVU3eGo3bFErU1RPY1JSUnMwUHYxTTZrWE5sVm1Q?=
 =?iso-2022-jp?B?VUd0OHBaUkpyd1U3MlBkS0NVQXJXMzNtOWFaSFM0bFVsQTJYSmZCMDNi?=
 =?iso-2022-jp?B?SDNJRVpEbXpVY2JKZFlFM21ZOENLZWVISmxhNnE4cUtoNUE5L1c4bWEx?=
 =?iso-2022-jp?B?MFYyampTQ2J0Z3FXN0Q3N2NiUnFtSU83Z0oyRmJLOURma3RCSnNZWXJo?=
 =?iso-2022-jp?B?WXJHRVBmSnQxNXBydk15ek5kR3I1T21oL1Z2c0xBR0VEamlhQ0srTFg0?=
 =?iso-2022-jp?B?OHRRUDdCUWdsNVBoQWJFc2dvWnRBamtnQ295eW52RTR3alFVRjdEWmhl?=
 =?iso-2022-jp?B?Tjl4dndpU2owVDRSL2R4bFVzS01MenY2U2JFWDBIRStjNThkTFVzQjZK?=
 =?iso-2022-jp?B?dk4zbHdnR1NEc1cvM0JCKzBDd21EVlRwbTZuTUo5Z2FGWHdQK0l5Q1Uv?=
 =?iso-2022-jp?B?S242RC9ZUExPVjVvSVFHQnh1dTZiUkZtOVlRVXc5RVpoTzUwZE1oM0lB?=
 =?iso-2022-jp?B?V2NiUU9RcStoTnpSQXNGU1l4a0lCMk8wZUxya2twM3lTVUNBbFp2NFk1?=
 =?iso-2022-jp?B?My9hVUxobUx5MWxEdlhMYWxDU2dWY2ZIRkE2R3FIcHdmZTdRYzNTWVRr?=
 =?iso-2022-jp?B?TXNUSXpoSGZlZnBTbUltYk9zaDAvZW11cXRZMDZwTVVmQ0IyVk9qQ2Fs?=
 =?iso-2022-jp?B?eHhocm5IYVRPbDZHR1d1UE9paSswcDVvRHFyaFVBS1Nua2UxVlN1VWJ3?=
 =?iso-2022-jp?B?YjhtOFJDcmp2SGFwM0loMTY3ejdONGFQZTFMY1J4MlhNdkg4azBDdkFw?=
 =?iso-2022-jp?B?aFlsVS8rSVlWRFhMU3l4M3NqcTBjVFo2SWxsRFQ5bDA3WlhkV011SldB?=
 =?iso-2022-jp?B?MVVQNVF4bTNxRjB5TDhuZlJZdFphS3gvakZhQ1kxNXVOSEJuRnJGVmxo?=
 =?iso-2022-jp?B?R2w4VENQV3IxS0kwOG5Ga05tOVBJNHFQaGxNNUFvR3BrcXJOL3QySnVG?=
 =?iso-2022-jp?B?OVZWeW5qRVBMV1U1TkplbEZLSUxWbkhndW1tSzJEUmp4akkyS3ZEcklX?=
 =?iso-2022-jp?B?S05PSTVWTDBsNVpLY0hyVFFiUTQwWU5SVWVwcU1xTlF2dmU5amZXNW5p?=
 =?iso-2022-jp?B?cWw1SDNzUUFjcG55RlRoNjNZdkNhM3l5TFhJSiszSDR5L3RUelFhck9p?=
 =?iso-2022-jp?B?VTUwY2ZpQ3cyVWdNOFA4MVhDWEp0UjhQOFMvSVp3eUdFUzFjdEl6UE9E?=
 =?iso-2022-jp?B?Z3UyVVpyTDlxUFJQTlZ0YVpOYVdqdWt6cHg2V3V0ZzBGOWIzOVZlWFdP?=
 =?iso-2022-jp?B?SUxLV1gzdHZYek8yZjhKdTJHM3phRFAwVFE2ekYxZ29KN1dUZXljQ1My?=
 =?iso-2022-jp?B?NzZ4L0RDVnlaZ2QzdnRSTmlVTkJmck54ZTRDcGdYWHB3TWdoNDVqN1pv?=
 =?iso-2022-jp?B?SS9mcnRUQjlxWjl4ZU5HVlJadVVpckJvM2NGVWtOcm0wNUdzSWU3WGxX?=
 =?iso-2022-jp?B?NDBXNnQ5cDk0Y0RtV2VOWnRmaElTTXlrYU5hRllCNEN1RHpab2pEUE9i?=
 =?iso-2022-jp?B?bmhoWk9LZUhwbEk0bzk4SFpvYXJzblZoQ21iQW04UjFJL0h5ak5tNFd1?=
 =?iso-2022-jp?B?SE5iMDdpbThBK3FSUWpMdU9zUWR4UXYwWm5FNEpqYTMvZ3hKZEgraUVT?=
 =?iso-2022-jp?B?Wk1OYVp2ZEhpVkh4eE51WDdNTXhuTlgvZmxUajlLQmpyRnpuSytodm1j?=
 =?iso-2022-jp?B?cWJNb0hDUm9Gcjg0cHRlK0Z3RWJXK1FUeUJGcERlbGwvSDNrQXdxdHpY?=
 =?iso-2022-jp?B?azgxbTdkdFNIcUovQi9xUy91TVhMQzhiZzFUWEg4OVp5cmZDdmZuMFBp?=
 =?iso-2022-jp?B?OTZ3b3MxWHgzakFKaTdRTFNSQlhYOVlJZzJwN0d6azVBMUNZMXhTaWZw?=
 =?iso-2022-jp?B?RkU5QmFmN1lSSWdaTkRsMXIvZUFRa2ZVNVcvNnZVb0NyaG0xYzR1SkFy?=
 =?iso-2022-jp?B?ZmNVQmt0TTM3Z0ZmZHNmVlU5TW9EV25sQkJJbFZzVUVBUkQxelJJZ1E2?=
 =?iso-2022-jp?B?eXdSc3RmdWtSYXBNY3R4d1VLWjMycy93MW5aRHE5Umo0eVJXTU5sYy8v?=
 =?iso-2022-jp?B?Qnd1YTUraU90VTdhaWorMlRGc3R5TE9XM1Bna0o0T3RNT2VwQVlnbkly?=
 =?iso-2022-jp?B?Y1NGKytMbGpCMjVlUDhHMDZZNEVFNU92emlmYjJ1V0NMYmwwWmhmaWpQ?=
 =?iso-2022-jp?B?MkVUb1pjd3pjcytHZEswOHJzN2F2TlkyWWoxUT09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0053_01DD8261.5384E5C0"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY1PR01MB10753.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee4cf6ba-bdba-4e46-76cb-08df502d0787
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:30:43.9879
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qs9Ua5MYVPq8lEbIj6h1ysZr4JVD6X4NMdYzUkLPz1NQe788bhHKh5bSIi0McmU4As5L+8g/scGEC/iv/HM7tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14900
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_203054_427845_A6663FA0 
X-CRM114-Status: GOOD (  22.87  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0053_01DD8261.5384E5C0
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit

> -----Original Message-----
> When the bitmaps are file-backed (non-cyclic mode, e.g. with
> --work-dir), exclude_zero_pages_cyclic() calls sync_2nd_bitmap() for
> every pfn in a PT_LOAD segment before is_dumpable().  Each call does an
> lseek() and a 4 KiB write() of the current bitmap block, even when the
> block has not changed.  Creating an ELF dump with zero-page exclusion
> therefore makes one 4 KiB write() per page of memory: about 268 million
> write() calls, 1 TiB in total, on a 1 TiB machine.
> 
> The sync is only needed when is_dumpable_file() is about to load a
> different block into the shared buffer, which would otherwise drop the
> bits cleared by clear_bit_on_2nd_bitmap() in the current block.  Use
> the condition is_dumpable_file() itself uses to decide to reload, and
> sync only then.  The last dirty block is still written by the
> sync_2nd_bitmap() call that follows exclude_zero_pages_cyclic() in
> create_2nd_bitmap().
> 
> Measured on a 2 GiB x86_64 guest image with
> "-E --message-level 31 -d 31 --work-dir=DIR" (bitmap file on btrfs,
> warm page cache), median of 10 runs each:
> 
>                           before        after
>   wall time               552 ms        100 ms
>   write() to bitmap file  524,353       81
>   kernel instructions     3.71G         0.27G
> 
> The dump file and the final bitmap were byte-identical before and
> after.
> 
> On a 256 GiB AMD EPYC server, in the kdump kernel with 4 CPUs and the
> same options, makedumpfile took 22.7 s instead of 99.5 s, and the
> zero-page pass took 2.1 s instead of 75.9 s.  These were two different
> crashes of the same machine, with makedumpfile 1.7.9 before and after
> applying this change; the function is identical in 1.8.0.
> 
> Dumps that keep the bitmaps in memory (cyclic mode) and the
> kdump-compressed formats are not affected.
> 
> The problem was found, and this change drafted, with the help of an AI
> coding assistant (Claude Code), which profiled makedumpfile with perf
> and strace and proposed the fix.  I reviewed the change and tested it
> as described above.
> 
> Fixes: 679a818f7716 ("[PATCH 07/13] Integrate filtering process for ELF path.")
> Signed-off-by: Yenda Li <yuandali@meta.com>

Thank you for the improvement.  The patch looks good to me.

Acked-by: Kazuhito Hagio <kazuhito.hagio@nec.com>

Thanks,
Kazu


------=_NextPart_000_0053_01DD8261.5384E5C0
Content-Type: application/pkcs7-signature;
	name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="smime.p7s"

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIIbHTCCA3Uw
ggJdoAMCAQICCwQAAAAAARVLWsOUMA0GCSqGSIb3DQEBBQUAMFcxCzAJBgNVBAYTAkJFMRkwFwYD
VQQKExBHbG9iYWxTaWduIG52LXNhMRAwDgYDVQQLEwdSb290IENBMRswGQYDVQQDExJHbG9iYWxT
aWduIFJvb3QgQ0EwHhcNOTgwOTAxMTIwMDAwWhcNMjgwMTI4MTIwMDAwWjBXMQswCQYDVQQGEwJC
RTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEQMA4GA1UECxMHUm9vdCBDQTEbMBkGA1UEAxMS
R2xvYmFsU2lnbiBSb290IENBMIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA2g7mmY3O
o+NPin778YuDJWvqSB/xKrC5lREEvfBj0eJnZs8c3c8bSCvujYmOmq8pgGWr6cctEsurHExwB6E9
CjDNFY1P+N3UjFAVHO9Q7sQu9/zpUvKRfeBt1TUwjl5Dc/JB6dVq47KJOlY5OG8GPIhpWypNxadU
uGyJzJv5PMrl/Yn1EjySeJbW3HRuk0Rh0Y3HRrJ1DoboGYrVbWzVeBaVounICjjr8iQTT3NUkxOF
Ohu8HjS1iwWMuXeLsdsfIJGrCVNukM57N3S5cEeRIlFjFnmusa5BJgjIGSvRRqpI1mQq14M0/ywq
wWwZQ0oHhefTfPYhaO/q8lKff5OQzwIDAQABo0IwQDAOBgNVHQ8BAf8EBAMCAQYwDwYDVR0TAQH/
BAUwAwEB/zAdBgNVHQ4EFgQUYHtmGkUNl8qJUC99BM00qP/8/UswDQYJKoZIhvcNAQEFBQADggEB
ANZz53xPdtCNv+y6or40xSgytXz8bJwsK70JnlO/a16qEUi25Qijs8o9YU3TRgmzPsOg42NVG/K6
76054UO5OKPmL4omO++gUFb5xgr9OM3EC3BRlJeYBN/DX5TVFckUQZzEXXVkFQ3/VTDsho//De8s
uWNG9qr837xp/S4SSGSa4JXwpu8pjwGxFbUMHaX+aSxpJHges6cccWLuysiXrBddisL4R4ZuKsRW
MZXQZ4mFK/lspl1GnQyqguSZUd1wt9tWPWHkauFc1vb+Pd5BzAeuY1K/U1P0K+nH/bb3gl+F0kEY
24GzBBzFH6SAbxUgyd4MiAod1mZV4vxIySkmaeAwggROMIIDNqADAgECAg0B7l8Wnf+XNStkZdZq
MA0GCSqGSIb3DQEBCwUAMFcxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNh
MRAwDgYDVQQLEwdSb290IENBMRswGQYDVQQDExJHbG9iYWxTaWduIFJvb3QgQ0EwHhcNMTgwOTE5
MDAwMDAwWhcNMjgwMTI4MTIwMDAwWjBMMSAwHgYDVQQLExdHbG9iYWxTaWduIFJvb3QgQ0EgLSBS
MzETMBEGA1UEChMKR2xvYmFsU2lnbjETMBEGA1UEAxMKR2xvYmFsU2lnbjCCASIwDQYJKoZIhvcN
AQEBBQADggEPADCCAQoCggEBAMwldpB5BngiFvXAg7aEyiie/QV2EcWtiHL8RgJDx7KKnQRfJMsu
S+FggkbhUqsMgUdwbN1k0ev1LKMPgj0MK66X17YUhhB5uzsTgHeMCOFJ0mpiLx9e+pZo34knlTif
Btc+ycsmWQ1z3rDI6SYOgxXG71uL0gRgykmmKPZpO/bLyCiR5Z2KYVc3rHQU3HTgOu5yLy6c+9C7
v/U9AOEGM+iCK65TpjoWc4zdQQ4gOsC0p6Hpsk+QLjJg6VfLuQSSaGjlOCZgdbKfd/+RFO+uIEn8
rUAVSNECMWEZXriX7613t2Saer9fwRPvm2L7DWzgVGkWqQPabumDk3F2xmmFghcCAwEAAaOCASIw
ggEeMA4GA1UdDwEB/wQEAwIBBjAPBgNVHRMBAf8EBTADAQH/MB0GA1UdDgQWBBSP8Et/qC5FJK5N
UPpjmove4t0bvDAfBgNVHSMEGDAWgBRge2YaRQ2XyolQL30EzTSo//z9SzA9BggrBgEFBQcBAQQx
MC8wLQYIKwYBBQUHMAGGIWh0dHA6Ly9vY3NwLmdsb2JhbHNpZ24uY29tL3Jvb3RyMTAzBgNVHR8E
LDAqMCigJqAkhiJodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL3Jvb3QuY3JsMEcGA1UdIARAMD4w
PAYEVR0gADA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0
b3J5LzANBgkqhkiG9w0BAQsFAAOCAQEAI3Dpz+K+9VmulEJvxEMzqs0/OrlkF/JiBktI8UCIBheh
/qvRXzzGM/Lzjt0fHT7MGmCZggusx/x+mocqpX0PplfurDtqhdbevUBj+K2myIiwEvz2Qd8PCZce
OOpTn74F9D7q059QEna+CYvCC0h9Hi5R9o1T06sfQBuKju19+095VnBfDNOOG7OncA03K5eVq9rg
EmscQM7Fx37twmJY7HftcyLCivWGQ4it6hNu/dj+Qi+5fV6tGO+UkMo9J6smlJl1x8vTe/fKTNOv
USGSW4R9K58VP3TLUeiegw4WbxvnRs4jvfnkoovSOWuqeRyRLOJhJC2OKkhwkMQexejgcDCCBbcw
ggSfoAMCAQICEHgDGD3+WNDO2k205RT0B5YwDQYJKoZIhvcNAQEMBQAwTDEgMB4GA1UECxMXR2xv
YmFsU2lnbiBSb290IENBIC0gUjMxEzARBgNVBAoTCkdsb2JhbFNpZ24xEzARBgNVBAMTCkdsb2Jh
bFNpZ24wHhcNMjAwNzI4MDAwMDAwWhcNMjkwMzE4MDAwMDAwWjBSMQswCQYDVQQGEwJCRTEZMBcG
A1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBTZWN1cmUgTWFpbCBS
b290IFI0NTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBANx5zG0G+W274FYEbH/gdcwt
BUnoS9xU7Ft3lXK/f2KdhamKJFBfU+XbdG+kKVsTKgmtmsUvwvd2O6FFRqpD5iT+K7BvMnAZRlp5
Ji/8PX1fZMtXzGFhqNmVbuOVoG5/RxIY1u8DyfuK+pq9ghWpVXdLEU9Z4GvDcfMM2FTVgWg+E7kV
LoeKPEQnNmIkbvgsBXIwYb1CkSPEnSWn2VSaFKMxrYB5DKdjbJijrFdHMx9lluHQ0jXa+XH3oaYl
tUFd3z5g2NH2n6XyuMwTqo/5sm7hgy2T3T6FGt3osVwmActJhfz80tR/hWKGdPnL7DUiogwwjzur
eetW8vpC8+35H0WJQCmt6pJ06lL9VrQr2qLtdcJuq85SkEv23vBJj5pI1IgZbUXmzIy53WRgYAJA
+LnPvFjrPYW5xgrTnAdmj8cYOSNG4Tweoy9QYZILPSts8aNHOFeRqw2Pxp1NBNImUlzlpf0qLRYq
AWnnqX3hNrexKsXZsY29uYvOzIuhPgtIzVCVNMTYCFnYayb0vvXUIhcAV8mumwQwM58L+99Woslu
VHbasZdiJ1kPEYoiG2SWP6jxtyRKjTxTfG2Ddj2yJkhz9UQWAS0JKo4WllDQcwZduyJIgkwKRlo/
gP9c8vKarCwI4Nbq8BI4gU+mEO1Gq8wWnAvPZKaZAoVEZ0at/U3nAgMBAAGjggGNMIIBiTAOBgNV
HQ8BAf8EBAMCAYYwKQYDVR0lBCIwIAYIKwYBBQUHAwQGCSsGAQQBgjcVBQYJKwYBBAGCNxUGMA8G
A1UdEwEB/wQFMAMBAf8wHQYDVR0OBBYEFKCTFShu7o8IsjXGnmJ5dKexDit7MB8GA1UdIwQYMBaA
FI/wS3+oLkUkrk1Q+mOai97i3Ru8MHoGCCsGAQUFBwEBBG4wbDAtBggrBgEFBQcwAYYhaHR0cDov
L29jc3AuZ2xvYmFsc2lnbi5jb20vcm9vdHIzMDsGCCsGAQUFBzAChi9odHRwOi8vc2VjdXJlLmds
b2JhbHNpZ24uY29tL2NhY2VydC9yb290LXIzLmNydDA2BgNVHR8ELzAtMCugKaAnhiVodHRwOi8v
Y3JsLmdsb2JhbHNpZ24uY29tL3Jvb3QtcjMuY3JsMEcGA1UdIARAMD4wPAYEVR0gADA0MDIGCCsG
AQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzANBgkqhkiG9w0B
AQwFAAOCAQEAOvlzQO2Pez2rAiyHFDhN+zIE3IAHKOqW95dgxyJ9V3UxPSBeZXXZkKQY2kO9Deov
mLViMFmf8R/ne8o8wnaznibmnwJXk9q5bnEFA152ZycgVneRnYzLOBWwhYlkoCQ8sZigV0uF9rCW
p8eJVbuF43YVo+7hRUdSeA4VOBBi/rzTJ5EQ93c8jdu5rXyxhGfl3NQWpXSudtTqLa9NbVDAx6TV
Pz1zq0+Vfwn4/FOfdhRDPPGFhHOp2YORVrkWlQcSW6Dr6Y7qPsbJFcJFE1qLhBJJ3vhy6Ex6Jegf
5moEbkl0TMRcwmlIpuWEPTwoiQYYVL3mNkUHH3nMous6itfAljCCBsAwggSooAMCAQICEQCC5e3V
cwjUz2NrpgAMsxccMA0GCSqGSIb3DQEBDAUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQKExBHbG9i
YWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIFNlY3VyZSBNYWlsIFJvb3QgUjQ1MB4X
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
BxMGTWluYXRvMRwwGgYDVQRhExNWQVRKUC03MDEwNDAxMDIyOTE2MQ4wDAYDVQQEEwVIQUdJTzER
MA8GA1UEKhMIS0FaVUhJVE8xGDAWBgNVBAoTD05FQyBDb3Jwb3JhdGlvbjEXMBUGA1UEAxMOS0Fa
VUhJVE8gSEFHSU8xJTAjBgkqhkiG9w0BCQEWFmthenVoaXRvLmhhZ2lvQG5lYy5jb20wggEiMA0G
CSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDKuiBlmNPtapAtHdggySGKKkFes02rTa0XxDr0DFZH
PbaX8pRTH5AL8v564OoPCb6v7GTiR01S9RKRT/UCDV/heMw1Jwx3KdCWnCjGBImucVnGd9HOKWzd
6uFNZ28CqYfVFxJxqn/w9r4+zbO336MCGVDsFzsZNuRkxRlgLe0sk4UVCF46uztTNrxO+8uc9WIy
clM2KS9n3bM5MI27+tRHNMNat6m21DBRdsZTowPUWI4qOZqFfXjKWMKv6Sj+YFqcnCV7eG0NYnGw
QLmevTnFYgWkMQxlu0fbCuIawW5e5ljjT9e13WFq2pTpwreKrkTBVhrt2J13Jqfck2sUjRURAgMB
AAGjggIPMIICCzAOBgNVHQ8BAf8EBAMCBaAwDAYDVR0TAQH/BAIwADCBlQYIKwYBBQUHAQEEgYgw
gYUwRwYIKwYBBQUHMAKGO2h0dHA6Ly9zZWN1cmUuZ2xvYmFsc2lnbi5jb20vY2FjZXJ0L2dzZ2Nj
cjQ1c21pbWVjYTIwMjUuY3J0MDoGCCsGAQUFBzABhi5odHRwOi8vb2NzcC5nbG9iYWxzaWduLmNv
bS9nc2djY3I0NXNtaW1lY2EyMDI1MGUGA1UdIAReMFwwCQYHZ4EMAQUDAjALBgkrBgEEAaAyASgw
QgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9y
ZXBvc2l0b3J5LzBCBgNVHR8EOzA5MDegNaAzhjFodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dz
Z2NjcjQ1c21pbWVjYTIwMjUuY3JsMEkGA1UdEQRCMECBFmthenVoaXRvLmhhZ2lvQG5lYy5jb22g
JgYKKwYBBAGCNxQCA6AYDBZrYXp1aGl0by5oYWdpb0BuZWMuY29tMB0GA1UdJQQWMBQGCCsGAQUF
BwMCBggrBgEFBQcDBDAfBgNVHSMEGDAWgBTZpKAnywokqjGqQ31zcMx/tSW7kzAdBgNVHQ4EFgQU
w9u3/gH19yZC7ZGPWDyQYyTELXYwDQYJKoZIhvcNAQELBQADggIBAKJ43VyUMLb823lPq81OLm2A
zXIZdzXNczvfWz4QDCOv/56bWu60ozYf1Mutf0VAXvFA2jXRwoWeICcayKzWrOLEMMBFIDOIRlvf
Xr7gizVHBZ9sXQfZS2FlJLNUXX6ptGL1ctudVBrCthB0wvRVVu8IE3FsY21NDhCwNPOBvHuP34wE
1SgCXkGxwMn5rywJLAEQ+qgg1leCixRcspNxIT1dlB9FD7373R0u+KzK2rIJmmddH/J8G+LyoaQY
RqD6sffQgdadhteiZ15uWkatIgPpHdDNzbeFsl1TfWPL67trnhdZ8wGxo/S6JeGF0zSLTm1hG56b
XayBsFXfBZ8dROHmujjEWz73oYxxNkwaXrncHwiA6O0DeQ2nhZrOmyyWgRjIiJU/zuYZ9+1Pp4nv
+Mxw+QbHAcOFWCRUbhwPS1N5IiFD9XMyCk3q6hLfU+g+n2lWaCTZiWFBZlJCqQiYCLRva+UneOV6
b/EDKbn6R3pPjl5k6xeWiyvIs9lIDiRUDJlbhAb6JgMO6EzARZ/NO2pcwBnuvbvEtihm6yMU+TyY
E9BPPLMkHZytbzuTqqkUPmjjN/3z3261/XoA/VPRZ0GL6O62Fn6sxZ7LvbAihUHgtKx1c+hQnxdd
/PpubVTGjB+nRL/2YMcWM2i2FzlP5t4U2LdyLkDQrMzIe9r6m4ZMMYIDazCCA2cCAQEwYzBTMQsw
CQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEpMCcGA1UEAxMgR2xvYmFsU2ln
biBHQ0MgUjQ1IFNNSU1FIENBIDIwMjUCDBz0fV3pYdF0rabWHDAJBgUrDgMCGgUAoIIB3TAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMDIwNDMwNDFaMCMGCSqG
SIb3DQEJBDEWBBQkFZQgelmnuA5fsaZZj8DvoV9yAzByBgkrBgEEAYI3EAQxZTBjMFMxCzAJBgNV
BAYTAkJFMRkwFwYDVQQKExBHbG9iYWxTaWduIG52LXNhMSkwJwYDVQQDEyBHbG9iYWxTaWduIEdD
QyBSNDUgU01JTUUgQ0EgMjAyNQIMHPR9Xelh0XStptYcMHQGCyqGSIb3DQEJEAILMWWgYzBTMQsw
CQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEpMCcGA1UEAxMgR2xvYmFsU2ln
biBHQ0MgUjQ1IFNNSU1FIENBIDIwMjUCDBz0fV3pYdF0rabWHDCBkwYJKoZIhvcNAQkPMYGFMIGC
MAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCgYIKoZIhvcNAwcwCwYJYIZIAWUDBAECMA4GCCqG
SIb3DQMCAgIAgDANBggqhkiG9w0DAgIBQDAHBgUrDgMCGjALBglghkgBZQMEAgMwCwYJYIZIAWUD
BAICMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBhREvqaZ3AJ7JGHDBni+WWecJzYvEE
IMkUW/lSRPFWMZrc6GkYSp7f6Ckv8jshfLJwHe63BMv3cjGPzr9Bj986JEDElKL9Pzu3XDET8Lci
jgiFQ6onW3KOkgARJvN210zk1ADqC1Odbi6cr1aDTw6iH2R/sSO3dDXD0jrQ53LViYuGDf8znpCP
fm0oxxVjtbNHJmo2Ugxgc5fW7eQZ9yvZBvcCBJDct0OL7jQYP5ZjZsEkzn2tNBPqCHUcrzefaTez
vRjLONIs4i1irmNTMo/9CH7S725gDmDah6R6sC++xEG9mobPIza9N9FttGxSbtoO21FkS1KrJ1ZB
hcYd+8ibAAAAAAAA

------=_NextPart_000_0053_01DD8261.5384E5C0--

