Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12E7606A31A
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 02:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=se3k6DUt;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=UlRliHB0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IE/HSo0fpIlKxNPxICW78tXB/X1vJlbpCVxUcj/9svI=; b=se3k6DUtc9AnzUUc6m4qqaZKUp
	c8BgHWdc/g/izuyS90RxGg9ZPzAUR7zZPA4w55tyYMQbbc3YUBPhXrRt8icWWGeGhq9rIAmdee/LR
	YI/xiwTMF0hJWfmYW8c0YG/Vvw5cOCGq/ULbOQ3wfhmR+iqvl+B9kJxiNcOTp/FjoXn9OL+5DKVic
	gerLWI9N/unaB16EJtxcioiXFGZXJehQZJ/t3aHp8mFPjS4uyopLmA/x1Pb3T5BL3gQ0EeR+l9hsL
	Tl9iykGJsI3jO+3GlTPOFTuP7kPhEEBlH5obidZmGCDtisOZYtbs7e3y9U7rRgwAHinTTy7ITyP1S
	UMRc6eBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqnh-0000000H8Up-31wg;
	Fri, 11 Dec 2026 02:56:01 +0000
Received: from mail-japaneastazlp170110002.outbound.protection.outlook.com ([2a01:111:f403:c405::2] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbqnd-0000000H8To-2Z85
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 02:56:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TXhK0zvSaRT7mYRUoX/+LuKO2BmrUHKrNIwyPdtR0QJnNIdnxYF6CTUOtEYEI+0I9dBuGgnU+DjpMkCQSSPJeuJCLuwXY3GujJIA4MvwnM9K1Wqp1h3otJXGWgRTTtKnJ9PPHlc0MQ8oZQzFxpfvJr1CoJYdt2K0WHKbev06v31ahmDvhxCW3xUY0tGXBZsqrPeWZnB6EgR4Ou+6WkF0NHCpFxll1ppbu4cVPvwBn4JsB4EFUwN46nwDrkbia/i9rYXHNPyoLYqBN4I+m/fJb3Yr4ByLTDt3kgSwebQ8wxgBsOxtB+Z/dgNIvOBikmlMPyNsefoCjX/h6GCOnfIxGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IE/HSo0fpIlKxNPxICW78tXB/X1vJlbpCVxUcj/9svI=;
 b=Aa1X+iBQotVulf+kjND9uFKfMGh8GcqsE6KwHC1n4EtRBeTyjLlc2R5NsCHqOQmk3wBGeFgCOuwevKKbOWLUsFOkJzPH+ic8FqjpnIfHeUCQFYqmoAc5YpZ+4pNtwQr4tEiwOty+FWeN3vp3FsMbdFXnGugrXuykluyK7Ns9HiV6k7dwUu3BAFjCsr7L8jr4gWNjk/Bqio0Yau8/PBo49xIJX4Wsk67O0gHYxUl1E1TsDzHnYdkGfKrLfbqQ+J2Cn62Ip0jZO2MMMaNTDxWUZrj8bcYv/RR/4bsjyUGa2svvMYADFq0YMoU/jVTWo3DZ/qp7lTUNjFMqh2cPBCxmnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IE/HSo0fpIlKxNPxICW78tXB/X1vJlbpCVxUcj/9svI=;
 b=UlRliHB0VhVNKAsVKxnlv0wtpuVBCwtzsrC2Js6qpznIC9vhPhBhh0ReOeo3Izy+cLA1rc/iJdhLpl/Hk1qmR5kIr+XsHF2qLxYjl2EyIuv5rCdeuSijELYNiH1XgXmmysF14QPURyH2cKrSQkJcMqmCryA9ua/S+QykDfUCeYb2ziDrQtuYYHSxhZ0eY3kc+9LSbIKBNcONlCDM8IMa3jPvJ2fNgRkDuPIh1W8Ef/PnIKGTHiNEn542TxBMiFqi2gpdhDGPogPrlBuVsrTznJxVAamRJewBTsd9fPnl2rnHICz+7YWpwKWZ28mjdF2971JaMtOn+7TLtWh1FhlNFQ==
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 (2603:1096:403:913::8) by TYCPR01MB11739.jpnprd01.prod.outlook.com
 (2603:1096:400:38c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 02:55:45 +0000
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de]) by TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 02:55:45 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: Jyoti Gupta <jyoti@linux.ibm.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>
CC: Venkat Rao Bagalkote <venkat88@linux.ibm.com>, Sourabh Jain
	<sourabhjain@linux.ibm.com>
Subject: RE: [PATCH v4] ppc64: fix vtop translation when a page table spans
 multiple pages
Thread-Topic: [PATCH v4] ppc64: fix vtop translation when a page table spans
 multiple pages
Thread-Index: AQHdgXlzu8HCKhDGzE+fzigEeRSz9rdXEiEA
Date: Fri, 11 Dec 2026 02:55:44 +0000
Message-ID: <TYKPR01MB592895EAAA6DA7363D6105B1EA84532@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <20261201094941.388732-1-jyoti@linux.ibm.com>
In-Reply-To: <20261201094941.388732-1-jyoti@linux.ibm.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB592895:EE_|TYCPR01MB11739:EE_
x-ms-office365-filtering-correlation-id: 253f1a96-47bd-4ddf-8d92-08df5732405d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|6049299003|366016|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261102124527099003|261102123227099003|261021130227099003|261021133027099003|261021123027099003|261021135927099003|261021121427099003|261022113327099003|261026130827099003|261026140227099003|261022115727099003|261026121527099003|261026135527099003|261022105027099003|261009223027099003|261022075727099003|6133799003|18002099003|22082099003|11063799006|4053099003|3023799007;
x-microsoft-antispam-message-info: a3jVOCRlPJRtew4gRayt2ihnKl5PI9KT8SN5pZqoKUCeyeeOoVz0eR4ayg1E2iyjG7vvBDCXDCwIyxNMRoz9PTt1vWItox4FPd4DXKNpT/0alS71r7BXPGft5eTMEXGqI5X8LUT4XP9W5VV81CWh/2fPbj1o68PpQMKyytv6IKXFyIbkTtLLSOipn5PzkpWMYMH4KjUiXHfi9+OXk4SINDKKKnIzL3Qwte9imIG+pi397rajsZaAJsGB0aaDM4JXl9fACT0sOpwogktX9V0OaJoE/gPko6+GAdMMmmgrO4YSkrU2iXJdK+q6tAKW1yGT8hkr2MU3n5Gv3vahBqx6UVb4Q0UAPaFxCdDwcD56s/uxLsrem6umsVDAPpq33Obd4GemTQRCUe8z2JN4t/fXJWE7NNsm2aiuq7ylYk94vj+l6ZuKwXThStorutpeF9UxaloDznz1iV3jqcCD+o+DA2EmGWTe36U7teVaWsi9zTrPzNb9Z+MTNSKqQ3iyIRmiZ2FvFb1ppgXdCSj4GtjV0zn81PL02/HIDKVwEhp0uUdSiWed0elEGtEYbTb9K68Fgx2fwK6PaD8JhI+QtS2trhbPtMc6mw1ShSavXN2rL6/gdCEo5/WwyLG+azTq58cz38yoDJUdx2xNEWC3KU0o985zzd7jooVt2qBaUU7Z7X4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB592895.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(6049299003)(366016)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102124527099003)(261102123227099003)(261021130227099003)(261021133027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022113327099003)(261026130827099003)(261026140227099003)(261022115727099003)(261026121527099003)(261026135527099003)(261022105027099003)(261009223027099003)(261022075727099003)(6133799003)(18002099003)(22082099003)(11063799006)(4053099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?cDNZV3RRU1p6NG5pWGxqaTcxdWh4bGZpN295eXRKUDluNDRKU2RSWUJm?=
 =?iso-2022-jp?B?bTBmK1VkcElOOUlxZjZZaHVwUWhCZ3BiYmZUQ2tzQ3RLL1kzMng0TWMv?=
 =?iso-2022-jp?B?OHhRTUkrcWVtNklTdFhiWElDUVV3K2N5RVE5RTBWTXhkUVZLZ01PQXh6?=
 =?iso-2022-jp?B?TXVpa1J2NHp0YkE3dE9hNWg0VVJGTnJtL01HdDBUR1ZOOUl2N3dTM2lq?=
 =?iso-2022-jp?B?M2VIN1gwTmUyeG9hUlFVYWJWamFNekN4K2lVSjBWdy9WZnZkc1MwN2E0?=
 =?iso-2022-jp?B?cUx0WnhJQXdZSlVuY1BJVlgxR1A1cDJLeXZFMWNnYitDNno0SDVMa0U0?=
 =?iso-2022-jp?B?bFAra1dXZklGeU8xZEtEanA3N0s4MURwR0pQRkxrS3VVYWFEYTk0a3hY?=
 =?iso-2022-jp?B?SDUvMHJVOG5TUWdQcjN5T2syNjJCL0pXV1YwS0Z2OENPd0E3Y3RXWSsy?=
 =?iso-2022-jp?B?ZTMxRzE2VjNRVWRHUjlTckNTbVBibFMzWWVIenJrQzd5Qm5WMW9JWHU3?=
 =?iso-2022-jp?B?bUIvZUxwL1ZnWVo4Zmt6aGpuZUdBZWE4VTJUaGcxWlQ0ekJySkVLWG5F?=
 =?iso-2022-jp?B?VjVuRHM5Zis2YkhvZGs5cmFuQ0lrQXRjZ2plN2JaTDAvZ1plUXRiVU53?=
 =?iso-2022-jp?B?Ry9TNDB6bmFHT3R3K2pCblhiRzNVWWpuNDdhdHAzUDhNYjNNN0loejVS?=
 =?iso-2022-jp?B?NE5vRHZSUnF1a1BtNXdBWk9iQXFlNXV0dVlCVW1YcVpWZk1FN2g4Y28z?=
 =?iso-2022-jp?B?QmNlc2Z0UklQOE53YWZUNlRPcXFXY09yZ042bjRnOTRmTDRNc0dvZDI4?=
 =?iso-2022-jp?B?QVBBSjRGb1BITC9UMjRYcWExaFlXaGQ2UmxLcTlqaUNUeGJPK2NBZEhk?=
 =?iso-2022-jp?B?REpseC9WRlUxYnJxNW1vODJjdFVmeDM0WWE5SUZ4dGpnSE5DQXdqamZQ?=
 =?iso-2022-jp?B?VUVnWlU5eFUrYUdrVi9GTEVBc3c0K0QyVVRsNk5PRmJqR2lTN0cyR3ky?=
 =?iso-2022-jp?B?U3A3VzdiY0lIdC9ZdDVVNnBuSzRKS3RaTk92Z3FWTFJscHJWSWFjWnRN?=
 =?iso-2022-jp?B?ZzduVWlQTjBzSW53R1VNQ0s1aHRhOHNGbFdPeUtmN05sc2tSNmFLQzBV?=
 =?iso-2022-jp?B?ZlNqL2QrQWcraExtNlA1NjJsdWFjMXZhTURZU0RmenhnNSthZW4ydExB?=
 =?iso-2022-jp?B?ck1Ldk9qRUNMaStlOER0ckZ1Y21HWnJ0dGRPUS8vRkkzSjNra3MyMEFG?=
 =?iso-2022-jp?B?UEkyR3BmSkU0Y2c4aXBVUWxQTGVJT204K2tiZmtsRXVpd0E1SWxFMXFy?=
 =?iso-2022-jp?B?THZWdk45ZzlkVVZqVGZTS05GWnV1WDJsVm11bUJZSE1mRkc3NVptQmdL?=
 =?iso-2022-jp?B?QjhMTXdFUUU4K25yQk5BeEtNS3ZxcTJ4bkFpN1pHOHkwWkNnMWhGUDVt?=
 =?iso-2022-jp?B?WTBuOTZEdzE1UnJQb1A2a01PWkxLV0lDYkdhVHlJckpuYjV4ckE0b0th?=
 =?iso-2022-jp?B?N2x5QmVKVlpSL1k1cS9PVWFqRWtRZnpyMGNJUUpPRXRNazhlMGFYSDBW?=
 =?iso-2022-jp?B?dDE2bnZpa3JHUldudzI1OG4weTR4YjFoY05BOVFFUTFKZVhzcjZURXd6?=
 =?iso-2022-jp?B?c3NwaDlFYmRRelN3SkdlZlYzSExvZHZ3bjd5KzBITVdPc0xqKzVpOGxW?=
 =?iso-2022-jp?B?OCtjMUZBSTJVaDkvUnQxQUxadUlJbHA4ZWJ3Vmxxa0QvZEFrdkJ0VjFl?=
 =?iso-2022-jp?B?MFVsMXlsYXR4b0VwZzVTeFpMRlZ0M2YwMkhxUEhXckpjY0tNQ0ZDNTM2?=
 =?iso-2022-jp?B?aEREMEdHUFFzb0VKVXk0ZVc1T0V4UDdQemJTQ0RPQ2ZGWVhtc0FoT2xr?=
 =?iso-2022-jp?B?bWlwaWlNNGxRTHdYeFM1TkRYenNFVndobXdBT3IwMFZZTURrc281SDZ1?=
 =?iso-2022-jp?B?Sk1CdzNERjlZek9tUHRUV29ybFpIaHdEK2VQWXhDemxCd0xyeTFkcW42?=
 =?iso-2022-jp?B?SlNQeU8vVVluVnFJVUpyRU01K0VJaThybmQ0SitKZUxRS3g5OEk3QUFx?=
 =?iso-2022-jp?B?K3Ewc3VPM2RYa3hxelJJOUU1Sko5T3ZIRWVkN3ZqakJYWXl3Ylc5U0Vw?=
 =?iso-2022-jp?B?VGszOEpYZU5YUjBHbXdmNTRBVUVSL3Y5blhiR0xTamljeTdkdHh5THVp?=
 =?iso-2022-jp?B?bEw3U05IKytMTmhOOFRnbllJdlNDa250Y0ZVNDdpaUR2VkI2NDVCYi83?=
 =?iso-2022-jp?B?cDRPUktzWXFhOGQ1c01jRGJLaHlhVE1idHoyMnFXY2VlYXVXVy9yUmxO?=
 =?iso-2022-jp?B?VVZJcHNLdXR3eVpWdkhnM2xiREVYQnMydXlNUUREenhROHF4N283bEVp?=
 =?iso-2022-jp?B?K1dlcTY5amhlK0dwSmx3UUpLb1dSa3lwQjl3UzFxUzhxN3BZbkFUd0hD?=
 =?iso-2022-jp?B?M3JLNXVtSEJjdnZ5NDliMVZVbW1Oc3BJKzVKMDM3RGRDY3VPQTFXVFZz?=
 =?iso-2022-jp?B?VUx4b0xHS3J5NzE4elNuUTdiQi92OW9xSmRUZz09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0102_01DD8966.8CE4D760"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB592895.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 253f1a96-47bd-4ddf-8d92-08df5732405d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 02:55:44.9217
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /qkc471nD5+KX7rYrQkFd6E9O8ASYCYzCsJTGcXi9i8j/mOTKVSQCqjhHsVMvf48MwQRkfcbq9TWQ3g8CznffQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11739
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_185558_102059_78A5E9FF 
X-CRM114-Status: GOOD (  36.22  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0102_01DD8966.8CE4D760
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit

Hi Jyoti,

thank you for the patch.

> -----Original Message-----
> From: kexec <kexec-bounces@lists.infradead.org> On Behalf Of Jyoti Gupta
> Sent: Tuesday, December 1, 2026 6:50 PM
> To: kexec@lists.infradead.org
> Cc: Venkat Rao Bagalkote <venkat88@linux.ibm.com>; Sourabh Jain <sourabhjain@linux.ibm.com>
> Subject: [PATCH v4] ppc64: fix vtop translation when a page table spans multiple pages
> 
> ppc64_vtop_level4() reads the page containing the start of each page
> table (PGD/PUD/PMD/PTE) into info->page_buf and then indexes into it
> using PAGEOFFSET() of the entry address. This is only correct when the
> whole table fits within a single page. For a larger table, an entry
> beyond the first page is read from the wrong place, giving a bad
> translation.
> 
> This happens at the PGD level on ppc64 with the Radix MMU and 4K pages,
> where the PGD has 8192 entries * 8 bytes = 64KB (16 pages). For the
> vmemmap address 0xc00c000018000000:
> 
>   PGD index    = (vaddr >> 39) & 0x1fff = 6144
>   Entry offset = 6144 * 8 = 49152 (13th 4KB page of the PGD)
> 
> makedumpfile reads only the first 4KB page, which holds entries 0-511,
> and indexes it with PAGEOFFSET() = 0, so it picks up entry 0 instead of
> entry 6144. With 64K pages the PGD is exactly one page, so the bug is
> not seen, though it could be if the kernel increases the number of PGD
> entries.
> 
> Fix this by reading the page that actually contains the entry being
> looked up, rather than the page at the start of the table.

This looks good, but I thought of another way.  Is it possible to remove
the info->page_buf and just read the entry size?

It looks like info->page_buf is used only in ppc64_vtop_level4() and each
page is used for ULONG() only once.  The other architectures read just
ulong size.

readmem() internally reads a whole page after all, but the size of memcpy()
will be reduced.  (Maybe it will not be different in time.)  Probably the
code will be simpler, ones for the other tables (PUD, PMD and PTE) will
also be consistent naturally.

What do you think?

Thanks,
Kazu

> 
> With the current index sizes the PUD, PMD and PTE tables always fit in
> one page, so the problem cannot be triggered at those levels. They are
> changed as well to keep all levels consistent and robust against future
> changes in table sizes or page-size configurations; there is no change
> in behavior at those levels today.
> 
> Before the fix (Radix MMU, 4K pages):
> 
>   # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
>   The kernel version is not supported.
>   The makedumpfile operation may be incomplete.
>   Checking for memory holes                         : [100.0 %] |
>   WARNING: Invalid free page order: pfn=234383, order=2305843009213693953, max order=12
>   WARNING: Invalid free page order: pfn=3c0c5b, order=3319433498405634048, max order=12
>   WARNING: Invalid free page order: pfn=5b0950, order=3319433532765372416, max order=12
>   readpage_elf: Attempt to read non-existent page at 0x18000000.
>   readmem: type_addr: 0, addr:c00c000018000000, size:32768
>   __exclude_unnecessary_pages: Can't read the buffer of struct page.
>   create_2nd_bitmap: Can't exclude unnecessary pages.
> 
>   makedumpfile Failed.
> 
> After the fix:
> 
>   # ./makedumpfile -c -d 31 /proc/vmcore /tmp/vmcore
>   The kernel version is not supported.
>   The makedumpfile operation may be incomplete.
>   Copying data : [100.0 %] / eta: 0s
> 
>   The dumpfile is saved to /tmp/vmcore.
> 
>   makedumpfile Completed.
> 
> Reported-by: Venkat Rao Bagalkote <venkat88@linux.ibm.com>
> Closes: https://lore.kernel.org/all/c6b26023-c629-4f09-a449-dffeaba06082@linux.ibm.com/
> Suggested-by: Sourabh Jain <sourabhjain@linux.ibm.com>
> Signed-off-by: Jyoti Gupta <jyoti@linux.ibm.com>
> ---
> Changelog:
> v3->v4:
>  - Update Closes: tag to point to the lore.kernel.org thread.
> 
> v2->v3:
>  - Add before/after makedumpfile output (Radix MMU, 4K pages).
>  - Add Suggested-by tag.
> 
> v1->v2:
>  - Expand the commit message: explain the Radix MMU 4K-page PGD case
>   with the vmemmap address example.
>  - Explain that PUD/PMD/PTE are changed only for consistency, with no
>   behavior change today.
>  - Add Reported-by: and Closes: tags.
> 
> Testing:
>  -Tested on both 4K and 64K page size configurations.
> ---
>  arch/ppc64.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/arch/ppc64.c b/arch/ppc64.c
> index 8ad9d6e..53b0004 100644
> --- a/arch/ppc64.c
> +++ b/arch/ppc64.c
> @@ -397,8 +397,8 @@ ppc64_vtop_level4(unsigned long vaddr)
> 
>  	level4 = (ulong *)info->kernel_pgd;
>  	pgdir = (ulong *)((ulong *)level4 + PGD_OFFSET_L4(vaddr));
> -	if (!readmem(VADDR, PAGEBASE(level4), info->page_buf, PAGESIZE())) {
> -		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(level4));
> +	if (!readmem(VADDR, PAGEBASE(pgdir), info->page_buf, PAGESIZE())) {
> +		ERRMSG("Can't read PGD page: 0x%llx\n", PAGEBASE(pgdir));
>  		return NOT_PADDR;
>  	}
>  	pgd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(pgdir))), swap);
> @@ -418,8 +418,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>  	if (info->l3_index_size != 0) {
>  		pgd_pte = pgd_page_vaddr_l4(pgd_pte);
>  		page_upper = (ulong *)((ulong *)pgd_pte + PUD_OFFSET_L4(vaddr));
> -		if (!readmem(VADDR, PAGEBASE(pgd_pte), info->page_buf, PAGESIZE())) {
> -			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(pgd_pte));
> +		if (!readmem(VADDR, PAGEBASE(page_upper), info->page_buf, PAGESIZE())) {
> +			ERRMSG("Can't read PUD page: 0x%llx\n", PAGEBASE(page_upper));
>  			return NOT_PADDR;
>  		}
>  		pud_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_upper))), swap);
> @@ -438,8 +438,8 @@ ppc64_vtop_level4(unsigned long vaddr)
> 
>  	pud_pte = pud_page_vaddr_l4(pud_pte);
>  	page_middle = (ulong *)((ulong *)pud_pte + PMD_OFFSET_L4(vaddr));
> -	if (!readmem(VADDR, PAGEBASE(pud_pte), info->page_buf, PAGESIZE())) {
> -		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(pud_pte));
> +	if (!readmem(VADDR, PAGEBASE(page_middle), info->page_buf, PAGESIZE())) {
> +		ERRMSG("Can't read PMD page: 0x%llx\n", PAGEBASE(page_middle));
>  		return NOT_PADDR;
>  	}
>  	pmd_pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_middle))), swap);
> @@ -456,8 +456,8 @@ ppc64_vtop_level4(unsigned long vaddr)
>  	pmd_pte = pmd_page_vaddr_l4(pmd_pte);
>  	page_table = (ulong *)(pmd_pte)
>  			+ (BTOP(vaddr) & (info->ptrs_per_l1 - 1));
> -	if (!readmem(VADDR, PAGEBASE(pmd_pte), info->page_buf, PAGESIZE())) {
> -		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(pmd_pte));
> +	if (!readmem(VADDR, PAGEBASE(page_table), info->page_buf, PAGESIZE())) {
> +		ERRMSG("Can't read page table: 0x%llx\n", PAGEBASE(page_table));
>  		return NOT_PADDR;
>  	}
>  	pte = swap64(ULONG((info->page_buf + PAGEOFFSET(page_table))), swap);
> --
> 2.55.0


------=_NextPart_000_0102_01DD8966.8CE4D760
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
bRdw20SFAAAAAAAA

------=_NextPart_000_0102_01DD8966.8CE4D760--

