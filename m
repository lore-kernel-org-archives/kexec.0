Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E6E606A31A
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 04:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dlgir1t5;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=n5DeMptC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7hfVXl+ne7ZLnTouVkIAtIFEqOeshpNmjcXQgQtWs6A=; b=dlgir1t5n+p1kOCjQsrqmsvqy2
	C+Fx1eRhIzdUA8eSDJ+oO3BA6B4/u92SziZPw4FqxX0lTMTSWgsvu7Po0lpC/PRguOvPZHuN9mcXT
	sloMT0nTVG3GBOjqjTF7VnqwUDRdofFJXzS+ZkDR6oSPR8RYMIAve3jxPbzqmemer14yCm3JAaWqe
	LSGdXQD2W2EF0N6KP7eApxd/0xF3/gMgtx9+nP1BJPVhjb6m8gkqXLRzQ7WM3EFLfIXrq/oqTuTk6
	DrqRNdmXnnPi2Wt+WmvW4LBU5zWiNZHX0qzWrbIoVIqNzjiqNqzpZ/PFEUMB9KQswSluDP/uP4tDz
	c2WvRBVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfruu-00000009huO-3WDa;
	Tue, 22 Dec 2026 04:56:04 +0000
Received: from mail-japanwestazlp170110001.outbound.protection.outlook.com ([2a01:111:f403:c407::1] helo=OS0P286CU010.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrur-00000009htw-0Sjo
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 04:56:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tieltgH7TyZIoARrJwcWrkeK9C7psjzoyZwkV9+2WcV1mRiCvPWbS5J7YzkBVrhIVKu/5hl9hi8Bx8CsBejmwhC43jLGjWeS7dffOkv+Dpioti8voTSIoZ71jcpu6+9nAIkf7oOlPAeMOKAmgZ8lp+I8DzBXTDnRVhiqiym+u2cAVEkphwvqOYZ4aQAk1g4PKC8oL2fIOq4RjeCfVs+5kpx46arUs9UE0TSOLAhoAPTftW1GLcm+QTcRIID1gQ7GauD+r4jMdNCxSwBPTIQQugMKy1LVVrAFDAqtuxC6P0eCScpIa+tcmBDGBuZpLi0pGrULVfLp35lUaMWn2bj89g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7hfVXl+ne7ZLnTouVkIAtIFEqOeshpNmjcXQgQtWs6A=;
 b=Z0+Y33jM0UM4GpKKVboAuYaIF2I6vmA/RpxzOi/OG51VF4t9kHgLTiD4YWcE3L2YceZ3Nhpi2+k446djW0SJpPLBuUXoIJVDq8pqsf0ob1Ziihg8Z5+wG0HTqtGnRPmO732K67IS1YNAIzJy8BIvenhQY18dTBtwowX3+2OEtFKDf6UeMI+ZITCzIyRwJJp1Y2+wRYMJFrOawfUfJn3gLBEwF7fDgudqFv3RiCmXTk0K2la3xBXfDYQyZkAP50zyHoo2QO0Ta/jFAPlBISQsWw3WpL2E4LI/3IQ0qkXEIUItW2u7LK8nelWTrUb9PcQozvrXtgoVZF7Mfpn2ptLjcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7hfVXl+ne7ZLnTouVkIAtIFEqOeshpNmjcXQgQtWs6A=;
 b=n5DeMptCI1nvErHHnMb1PfSrP0xGyemo3vYWHTCMrjsz53p5PtkV/n10mHhIIsO1zs7HBGvzVxvn2PQTmYGqbFQBnCqpaQhc5B/CEn017GWAJ79NFpkugGLGAr0pzPSq9pgEQEAyu0E85ejlNaw3MfscA6wxDEnCD7C41rQil/3UYWRMhix1CbGDXBoZgeL/ScCQ0Q/pks+b7vgJLToeAXtFiak3jwQADhfsHsyJYWVQnWCC26tWAQmzmFrKE4H0JogXJ3BYw/ld2ShSBSji5y7lHsGnAUnhBlmCM9G0BEKwSdFlKXRL2GwzqzWJiXat4shnF+uxryUZXutq8aWnNg==
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 (2603:1096:403:913::8) by TY3PR01MB9917.jpnprd01.prod.outlook.com
 (2603:1096:400:228::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:55:47 +0000
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de]) by TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:55:46 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>, Suresh H A <Suresh.HA@bmwtechworks.in>,
	"kexec@lists.infradead.org" <kexec@lists.infradead.org>
CC: =?iso-2022-jp?B?WUFNQVpBS0kgTUFTQU1JVFNVKBskQjszOmohIT8/OHcbKEIp?=
	<m-yamazaki2@nec.com>
Subject: RE: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Topic: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Index: AQHdh89GoNxmpYNKOkO3KZWX4R+sVbdVX+nggBMxQAA=
Date: Tue, 22 Dec 2026 04:55:46 +0000
Message-ID: <TYKPR01MB592895AE952BDAD568D3ED1D648458A@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <MAXP287MB42402256CA11C2CB09700E87EE552@MAXP287MB4240.INDP287.PROD.OUTLOOK.COM>
 <TYKPR01MB5928951B0CC06CB9A8D085C46384542@TYKPR01MB592895.jpnprd01.prod.outlook.com>
In-Reply-To: <TYKPR01MB5928951B0CC06CB9A8D085C46384542@TYKPR01MB592895.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB592895:EE_|TY3PR01MB9917:EE_
x-ms-office365-filtering-correlation-id: 177a4c6e-05b0-496d-781a-08df5fe7d78d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|6049299003|23010399003|366016|38070700021|4143699003|11063799006|56012099006|18002099003|22082099003|6133799003|3023799007|4053099003|10067099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003;
x-microsoft-antispam-message-info: ZA6BwKIADWFkyTs3D+kckNOnl3EMB4hPOTd4TFWDv9T/GC+PgqR5k+TESEthicF4y5nrGH1TYKdR/XxOj6GUfm66SCZmckMF991IjoqKVT7xv0AFrNl6wOFzZ+kC0DVdnqZjA772n/P5SvkYHUC8qo91HNdUIhiK1OOEELD6Du8kKQHBHmBCwoKx0Kk3YHOL/UZfr6zhKFykr8REz8c8R7SJpGTUhtOidnmzodr157OYUfg3gmFiPA3EmsfruMIMKwqYUtfITvBKVQTp/4Y3vXSQnFnZkTly06mEP0zktDPrFIjlfDKHyMsD20Z2GTYPnygGzr6qK6R3ukYZpzvVyvvV/lG/7kbbI8wgQ298xH7qe7D0jeF1LilCCJfgQVFRKdw/v4HlJrrYlo4S8wJaydUgK/sev2olFt1shU8vWV0mgs24sPkpUe/PklwI2S9RHduYnuxj0xlDXgPDGGfm+U+5ExJIVEIrOc3GoetEBYEazqQ++OcdGT4GEYvlJpn48T9Vc3nBc1cVYiF87PJjk62DcCne84MCOnGTfuDCTqOXsaKZ0z7pfCACUBW9z1CL4BY0ybqHb9R6Hhqh90fCxcJ/SBtEgMHxd9hRCepbHhcfqJBRJIkwsZl0U2WRdHHa5i1VVl957unWKWzOclbBqsvJVwhmmjH9OhKnhWzjlEvwcJ6NFw7CuQrlrnjDQXqtbTOAHZmzzCIC5F70VQd3wi1pCki+0H5jmeBkWR3il6g=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB592895.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(6049299003)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(56012099006)(18002099003)(22082099003)(6133799003)(3023799007)(4053099003)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?UVZwdCs2MS8zelZCSlhmSXdBWWJneFhtckhkY3phZjg1R3dDNkJmV25M?=
 =?iso-2022-jp?B?S0prOHZOWUlQVnFYa0JPak9PNDYwNFVlRG9rTzRMTkFhVXFqdmw1cGor?=
 =?iso-2022-jp?B?UXpILzVpY2pTWXJpRlFCSzNZV1pmWmxMOGpwalpvR3VTS2U1V1NZV0J0?=
 =?iso-2022-jp?B?K3Fsc3M5bXRaUXdveDVLby9pejRDOWR2YW5LZGlwR0d3ckpmTTdkRnVE?=
 =?iso-2022-jp?B?MGVkSVYxNnVpek9haTRld0EreWpJVTBWWjdPb3pqN3pVclJSSzF3VjBK?=
 =?iso-2022-jp?B?OTVhQW95cVgxVlBkRlZ4MU9ISHE5MmFqY0VDa2hPQm5iTVJNNDA2TkRI?=
 =?iso-2022-jp?B?M01iYUx6RFpRYnlNZktnM2J1VU5MQ0MvL1JwbTcxYlFFclpwSlByNGF1?=
 =?iso-2022-jp?B?d3Vqd3cySnNoUnJzRlNCR2NGMnR2NVA0cjVkbG00SkJ1MWF6QzA2L05O?=
 =?iso-2022-jp?B?NVRWRjJ1QUZyTVdlSEZmR1RaVEpmWjRQaDRybmxlc1AvR0F0SXVsa1A0?=
 =?iso-2022-jp?B?WGFZWG43clYrVlBFM215OGFXVWhKQlB3SThBZisxendiQUFSd3E3Q253?=
 =?iso-2022-jp?B?bUxlbWpyd29nbVpkYnBndGpSL08ySmFhemQwb0tHNmN1RFo3d3N1Rnc4?=
 =?iso-2022-jp?B?Q3R1aCtzRDJpazhYNTNSRGRpYmZrbExNTjBJV2N2TWVISkVjeFFtSzh2?=
 =?iso-2022-jp?B?LzYzaWcycW1qYUlaNlhCa0pVaFVBbnVvbVl0aHpiMldDQjk0UjFZYVk4?=
 =?iso-2022-jp?B?SE1ZZDc0ekxFWDRQM2NSVTM1K0NBNHNDdWlDa0Y5czh1WFlpdFhuZC9S?=
 =?iso-2022-jp?B?YWxGZXB2RXNuMllKMUx2dHlNK2YzNUorQVU1U3dFZWtLL0lyVG1NTG1J?=
 =?iso-2022-jp?B?SlhMbzJzVllpZSt5U2hqQ2NZdWJwK011TS9xUWJXbFBDbG9tL0dxZ29U?=
 =?iso-2022-jp?B?K1o5Zmc0QkFVQ2duODNvZ2NUcDFqa1ByeUdqNnROckxMU2R3Y3JrbmFX?=
 =?iso-2022-jp?B?Wk4rRm5yREUzUU1uQkpWSXN2d2o4SVFtbStSNEZhWXQ4MTVFVUI4N3Rv?=
 =?iso-2022-jp?B?bzluc2NkNkVtZ0hrOEgrVG5OeGFhMStoekJGVGNNSnliRHI2aXAvampM?=
 =?iso-2022-jp?B?cldTMEVkby85bEhuQjR3QURaNWRrV3dYNkJQL0o4NEJDMERjUWo5MGpi?=
 =?iso-2022-jp?B?b2lVUlpIZmIvazU1bXVvanRRcHJyL2NOQjh1eGNIOWE3a2xrci95OTNF?=
 =?iso-2022-jp?B?L01MRjJBU2doZXJMY3lyQ2VIL2FVcHVhZEZHZ3R0TmEzd0hCZjVIMW9M?=
 =?iso-2022-jp?B?bFJoMCtqQkthUjNvckI5eEtETUJLNVdJNnA3a1ozb0gvaEJMcW1HV1Ro?=
 =?iso-2022-jp?B?cCtJUDlydmw3SjlieVRneVR2TkhtQ0JFSGE2RjBFOW42aEFlMU1Jemp1?=
 =?iso-2022-jp?B?S0lsYW9Hall1Q3lIUW51OXNpR25KdHFoamdWcTBWZC8rQkhyMHFrQW9o?=
 =?iso-2022-jp?B?K2lyVWhmRlhyczZpZVp6RlBkenphd0ZwZ2hpUTlDNlNMSE1uS0IyQ3Ur?=
 =?iso-2022-jp?B?akZhb0E3NVFjQnNGbVJRRllzUjJEK25hcFR6Ry80V2NQSXQ4OGJuSGRq?=
 =?iso-2022-jp?B?cWRLTHFaSTRWY1FxUSttQ2c3TUlJd2tqeGtyUEx0MHFwVTE4L2g3ZlZz?=
 =?iso-2022-jp?B?YU15enIxQnM5K0VJRGZicVBPYUNya003LzFZaStsdE1zOEtmRzVObXZz?=
 =?iso-2022-jp?B?YlNUQ3lwbkFLS2s5aG1OZ1MyY205bU80TmZCZndkemQxekxwQ3dnNWdL?=
 =?iso-2022-jp?B?d1hkbkJzcVdnYTl1aE5HWEl3RmY1UVJrSEowMDgwSytlMmd5R2lnbjRO?=
 =?iso-2022-jp?B?Q3JMMFRvN0ZmTVRzMWJJSXFqZE1HYkFNKzM3eGQ5dHRnSDNWNHFRa2lo?=
 =?iso-2022-jp?B?M1QrcVY0YVFTWXJmZElDdVR4VDYyTDlLT0FqcGFER3dBRk9oTm13NWFQ?=
 =?iso-2022-jp?B?NEJVTCsxTW83SmtzRitUVkIwbm1EUlVJYTM2REkxVFF2WlJsVGZhRFpT?=
 =?iso-2022-jp?B?SkdJNmZ3S0JkNlVOOHI5Qkh5YUc1U0hxc0NoUVJ1WGRld2luNm5UcVN1?=
 =?iso-2022-jp?B?bUZQZjZMSjMwUnpTcnFxQWFqa2VYZFMvcm1SYTVpKzZFNmFCanJ2cksw?=
 =?iso-2022-jp?B?ZkFEQUlPUzVvZjh4Smc5QjFuYk02eTg4ZFdmTnY0VDJIOGFWSVY3eUpK?=
 =?iso-2022-jp?B?VlZYRm1QNlFqSXhwSTVodmFheko4Vlp1Z3NNQ3dTS0t1TkVydUVHK1hu?=
 =?iso-2022-jp?B?YllTMlB1QUNSQmJuL0drN0NSajVtUGNhN003Zk9CTzNCOUhqUGZKWllS?=
 =?iso-2022-jp?B?cUREWDFUbmhVbmFpblFiVzN4ditRakR5U0ZGZ2RxaVZCOTNyODZLakRj?=
 =?iso-2022-jp?B?V09kNzhQSnVuemRMY1pZcVIwQlUrSDdYYklPRUNTZmsyYWUrOExEM0tF?=
 =?iso-2022-jp?B?UmtQTFp6QXBNUzIrVkxRZUY5NFI4c1pWNE1VUT09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0088_01DD921C.23FBFF80"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB592895.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 177a4c6e-05b0-496d-781a-08df5fe7d78d
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:55:46.7561
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KIEUkOE+5cbrfiu7xUOCNUb3eSuKoYwvdU8w70m3Zhk3Hn0x9yObsbyzpungKJrY/1IncLOzLnFcAd+zlHKQVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB9917
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_205601_435905_155C0442 
X-CRM114-Status: GOOD (  33.83  )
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0088_01DD921C.23FBFF80
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit

> -----Original Message-----
> > -----Original Message-----
> > Hi Kazuhito,
> >
> > This patch fixes several resource leak issues that can occur during allocation failures and vmcoreinfo
> > parsing failures.
> >
> > Summary of changes:
> > Free the bitmap structure if bitmap buffer allocation fails in initialize_bitmap_memory().
> > Defer assignment of info->bitmap_memory until valid_pages has been successfully allocated, avoiding a
> > dangling pointer on allocation failure.
> > Preserve the original buffer when realloc() fails in write_eraseinfo() and reassemble_kdump_pages(),
> > allowing it to be properly freed on the error path.
> > Close /sys/kernel/vmcoreinfo when reading or parsing its contents fails in get_sys_kernel_vmcoreinfo().
> >
> > These changes improve resource cleanup in error paths and prevent memory and file descriptor leaks.
> >
> > PR: https://github.com/makedumpfile/makedumpfile/pull/22
> >
> > Could you please review this change?
> >
> > Thanks,
> > Suresh H A
> 
> Hi Suresh,
> 
> Thank you for the patch.  We have some tasks in our queue, please wait
> for a while.  Normally we use this list to discuss, so I paste it below.
> 
> Thanks,
> Kazu
> 
> --
> From 6bca734b4da2a19f86f51f7db96658b1571b72ee Mon Sep 17 00:00:00 2001
> From: Suresh H A <Suresh.HA@bmwtechworks.in>
> Date: Tue, 8 Dec 2026 13:09:42 +0530
> Subject: [PATCH] Fix resource leaks on allocation and parse errors
> 
> Free the bitmap structure if its buffer allocation fails. Defer
> publishing the bitmap pointer until valid_pages has been allocated,
> avoiding a dangling pointer if that allocation fails.
> 
> Preserve the original buffer when realloc() fails while writing erase
> information or reassembling split dumpfiles, allowing it to be freed
> on the error path.
> 
> Close /sys/kernel/vmcoreinfo when reading or parsing its contents fails.
> 
> Signed-off-by: Suresh H A <Suresh.HA@bmwtechworks.in>

The patch looks good to me.

Acked-by: Kazuhito Hagio <kazuhito.hagio@nec.com>

Thanks,
Kazu

> ---
>  makedumpfile.c | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/makedumpfile.c b/makedumpfile.c
> index b21917b..706d17c 100644
> --- a/makedumpfile.c
> +++ b/makedumpfile.c
> @@ -3995,6 +3995,7 @@ initialize_bitmap_memory(void)
>  	if (bmp->buf == NULL) {
>  		ERRMSG("Can't allocate memory for the bitmap buffer. %s\n",
>  		    strerror(errno));
> +		free(bmp);
>  		return FALSE;
>  	}
>  	bmp->fd        = info->fd_memory;
> @@ -4002,7 +4003,6 @@ initialize_bitmap_memory(void)
>  	bmp->no_block  = -1;
>  	memset(bmp->buf, 0, BUFSIZE_BITMAP);
>  	bmp->offset = bitmap_offset + bitmap_len / 2;
> -	info->bitmap_memory = bmp;
> 
>  	if (dh->header_version >= 6)
>  		max_sect_len = divideup(kh->max_mapnr_64, BITMAP_SECT_LEN);
> @@ -4017,6 +4017,7 @@ initialize_bitmap_memory(void)
>  		return FALSE;
>  	}
>  	info->valid_pages_num = max_sect_len;
> +	info->bitmap_memory = bmp;
>  	for (i = 1, pfn = 0; i < max_sect_len; i++) {
>  		info->valid_pages[i] = info->valid_pages[i - 1];
>  		for (j = 0; j < BITMAP_SECT_LEN; j++, pfn++)
> @@ -9291,7 +9292,7 @@ write_eraseinfo(struct cache_data *cd_page, unsigned long *size_out)
>  	int i, j, obuf_size = 0, ei_size = 0;
>  	int ret = FALSE;
>  	unsigned long size_eraseinfo = 0;
> -	char *obuf = NULL;
> +	char *obuf = NULL, *obuf_temp;
>  	char size_str[MAX_SIZE_STR_LEN];
> 
>  	for (i = 1; i < num_erase_info; i++) {
> @@ -9316,12 +9317,14 @@ write_eraseinfo(struct cache_data *cd_page, unsigned long *size_out)
>  			 */
>  			if (ei_size > obuf_size) {
>  				obuf_size = ei_size;
> -				obuf = realloc(obuf, obuf_size);
> -				if (!obuf) {
> +				obuf_temp = realloc(obuf, obuf_size);
> +				if (!obuf_temp) {
>  					ERRMSG("Can't allocate memory for"
>  						" output buffer\n");
> +					free(obuf);
>  					return FALSE;
>  				}
> +				obuf = obuf_temp;
>  			}
>  			sprintf(obuf, "erase %s %s", erase_info[i].symbol_expr,
>  							size_str);
> @@ -11386,7 +11389,7 @@ reassemble_kdump_pages(void)
>  	struct page_desc pd, pd_zero;
>  	struct cache_data cd_pd, cd_data;
>  	struct timespec ts_start;
> -	char *data = NULL;
> +	char *data = NULL, *realloc_data;
>  	unsigned long data_buf_size = info->page_size;
> 
>  	if (!prepare_bitmap2_buffer())
> @@ -11516,11 +11519,12 @@ reassemble_kdump_pages(void)
> 
>  		if (SPLITTING_SIZE_EI(i) > data_buf_size) {
>  			data_buf_size = SPLITTING_SIZE_EI(i);
> -			if ((data = realloc(data, data_buf_size)) == NULL) {
> +			if ((realloc_data = realloc(data, data_buf_size)) == NULL) {
>  				ERRMSG("Can't allocate memory for eraseinfo"
>  					" data.\n");
>  				goto out;
>  			}
> +			data = realloc_data;
>  		}
>  		if ((fd = open(SPLITTING_DUMPFILE(i), O_RDONLY)) < 0) {
>  			ERRMSG("Can't open a file(%s). %s\n",
> @@ -12044,12 +12048,14 @@ static int get_sys_kernel_vmcoreinfo(uint64_t *addr, uint64_t *len)
>  	if (!fgets(line, sizeof(line), fp)) {
>  		ERRMSG("Cannot parse %s: %s, fgets failed.\n",
>  		       "/sys/kernel/vmcoreinfo", strerror(errno));
> +		fclose(fp);
>  		return FALSE;
>  	}
>  	count = sscanf(line, "%Lx %Lx", &temp, &temp2);
>  	if (count != 2) {
>  		ERRMSG("Cannot parse %s: %s, sscanf failed.\n",
>  		       "/sys/kernel/vmcoreinfo", strerror(errno));
> +		fclose(fp);
>  		return FALSE;
>  	}


------=_NextPart_000_0088_01DD921C.23FBFF80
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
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
VFxnGrY2AAAAAAAA

------=_NextPart_000_0088_01DD921C.23FBFF80--

