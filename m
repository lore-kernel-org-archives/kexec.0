Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7307606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 00:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MZRojhZm;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=Wnwhaga3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=81qB7n6VVRgqaP9axVC2SfC8MXEsq5jKMsexSojXiXg=; b=MZRojhZmIVvQe8IiCZTrpr4bBy
	Oi0XQwYPdw9ijMdVW3BYsDYImsiv3lC1zbyAW8AyQGk9PCcAcbjRiKFP/poG/Cjx21C8GXelz5UeU
	rhILdYarmpkvZWqYSeDHlXLs2wJYJrNGGa9dy8qEaSr/khjBsYEdP63dgkvPkjvYLMzXwbKxM+DMU
	5DxvNsP5O4+gIvZWMgQNQ4RRpoQr3ASNeE37QhgdbcBYa5BiJn7mrMg5Fjf2KyEncLCV8tSG+AmgT
	IzIjTCHj6Yob+UXVuJxDP1CYfu2Z69BhfixChJ6FsWrSPu06ykHo53tu+X7CS79kRXYjh1AOgI3+T
	NyRReoiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcSm-0000000BskF-32fB;
	Wed, 16 Dec 2026 00:01:44 +0000
Received: from mail-japaneastazlp170110002.outbound.protection.outlook.com ([2a01:111:f403:c405::2] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcSh-0000000BsiD-0qIY
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 00:01:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tUa5UmXvBAgw3vns1bzw39jU3ml33zzzgxPPdiw4XSTu/PeeSujOhdpVd8lq4/AZ2JB+QcqQLVMYnbsMt8ZaWT0aVvKm90YTvOtArHsxudvmU5BOBWFLiEcFKZ5l/O1MPpzEksShbRRZd6bFWQNg2JSSQdNvK3lJQ0rytPAzgtqbR/fbXfvH/uZsv+m1uuA/yucqS7Wdxz74matYZzt9SSFl1BYxCbeP6sBHDFKfm8D+5BzztWa2i8Si91cD2hvRIVnGsBQS/J2KwBfMpbBb7eBos0DyYbHUhDNj2S+wlpolbwerN//Ji/cTDzld1DgjYIHZ5dA7/YgDxA4Uq7IeOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=81qB7n6VVRgqaP9axVC2SfC8MXEsq5jKMsexSojXiXg=;
 b=PjMh6K9SagTDy+JQPGsdT+FHSNWw28kUMiBRiBcC/EmGuw8Z4KFFga8BL7b1BX6+iOG5OKxVISzmeXivWUUKZgnlClKPYZc1GG4VCJRUXfVK1D+UwXugzzz2gQ3iGgmWSVjRoJXPXYLrNq6P7Q7wmewZoIOdWKvJqGD37cYmWHTfFoNFb9TGw+nF6oJgCJsCblVznXT0wurGRh3mUDQUqu8XnLHx/JtJbbc8Pw3FKEJreIyFfzGJIJsXpjbIF+s2WgbmREOou2Q5ls5N5xCxI9EQOdMDhCsrbhkv5VSBwbLaW1x/XZw5YllDSJuS1wcLqoe5ClybDgDoyNfjl4Nwhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=81qB7n6VVRgqaP9axVC2SfC8MXEsq5jKMsexSojXiXg=;
 b=Wnwhaga3TCVErUQa3DAvDLvGF92IzKFXXgoHTNDLROH1MGfztSndT6TFwBmfRdiViIg/n6noD0EMXMPn/lMJo/gDUHcAtqjIis3t1UW33iN3BD0PuV3qPIPs2Ah5BycbrBWksmm+3CBdx38brDwUyeRVVdzouGljEdsp4KYa0hercIzdjvz8z1oVka41oc/bdPvmSSvfxrT9qm4wT5i5Js1VTr2z7nQ1gtVuXBffyy9s06IiiHuVO9+2zXl+uDvwjF56YQc+rv3i6bux66XGMKdTR/EkYuU5pqlyOxgVQS1MuwGAC6wMqIwwUmB/uv5399obhN5Jg305+1vby7ebPQ==
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 (2603:1096:403:913::8) by OS9PR01MB292125.jpnprd01.prod.outlook.com
 (2603:1096:604:541::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 00:01:27 +0000
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de]) by TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 00:01:27 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: Jyoti Gupta <jyoti@linux.ibm.com>
CC: "kexec@lists.infradead.org" <kexec@lists.infradead.org>, Venkat Rao
 Bagalkote <venkat88@linux.ibm.com>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: RE: [PATCH v4] ppc64: fix vtop translation when a page table spans
 multiple pages
Thread-Topic: [PATCH v4] ppc64: fix vtop translation when a page table spans
 multiple pages
Thread-Index: AQHdgXlzu8HCKhDGzE+fzigEeRSz9rdXEiEAgAb+s4CAAMjccA==
Date: Wed, 16 Dec 2026 00:01:27 +0000
Message-ID: <TYKPR01MB5928950B65F5CA19DA86EDBFA6845E2@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <20261201094941.388732-1-jyoti@linux.ibm.com>
 <TYKPR01MB592895EAAA6DA7363D6105B1EA84532@TYKPR01MB592895.jpnprd01.prod.outlook.com>
 <8a51f646666c90e3dc3f59e787a9eb50@linux.ibm.com>
In-Reply-To: <8a51f646666c90e3dc3f59e787a9eb50@linux.ibm.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB592895:EE_|OS9PR01MB292125:EE_
x-ms-office365-filtering-correlation-id: e23f80a9-60da-4860-1816-08df5b07bb4c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|6049299003|1800799024|23010399003|376014|11063799006|56012099006|4143699003|6133799003|4053099003|38070700021|22082099003|18002099003|261022115727099003|261021133027099003|261021123027099003|261026130827099003|261028144727099003|261022113327099003|261026140227099003|261026135527099003|261026121527099003|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261021130227099003|10067099003|261102123227099003;
x-microsoft-antispam-message-info: ayeD4+aiZHtKcqBQTK4BepN9oqp5e/lW/yOvmkWwSbVpNEk37yiIfXkVzcKrnUiJcsXrBQ5DlbJ4HkgeZPTGwIFnjNNJZIbL26wR0t3tw2cHS7DJkHTcUaLNjvfOUbC9nnEURQmwVomqevAbCA/rPp5zyl/b3r/3xqBtyTte4ltbt4qt1JYDqsoJwa0JTshIXh5AwhB1U6aVXp5yR2Mr1cFgmQE8hyYOatyeq8zBPcPis967JWZGm7KzoquyVR/M5RS7T6REidvsksMS7p+giO9lH0H8RbW4cAVHgrMei2f0q7ylvHac7C9Ja+/rm52Ixm7sL2QGybN1l3tdIaeANKvskNkv2lvLZB4SXhs7XCDiJAic0vL4DbQvBS/N/hBod0ttVcRa0vWHIIvwGNUhrX1edGcHUKz5Dr1ONkRw5ZiIl0iboVBPh5uBiAPC671MDT0iI3OeldE2+gUHmURrZ+4aKV7SYfzzLY62cwsIOrWGHbLy/7jaYhqtvHX+lQkVEpTE3Od7u/k14TxKXa07G+9j4++GL2Uyvdn8XeKXQjQD9vVxJWxqizLcyfAxFycaj6oCgXHSXaJppuJTC8ZPZMDDXW8ZE2lYhn32JOPVV5NkWqwgmO41XJSkQRI1oiDPrzQVxYnqmkvTG7P73tnrHrsuPeQ1ELpSSP7+eEZxhgDEOrMVku1bMpos/thFbc4ej2kMi1o/bu+60Psb7ct2QVfOyuzDeyQlmSMpB5sHMTk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB592895.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(6049299003)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(4053099003)(38070700021)(22082099003)(18002099003)(261022115727099003)(261021133027099003)(261021123027099003)(261026130827099003)(261028144727099003)(261022113327099003)(261026140227099003)(261026135527099003)(261026121527099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261021130227099003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?azZneVNzakFvd2NOcDQ0ZWZseVNNQk5qa3ZGTnVuMzRVckdBbnROQTM0?=
 =?iso-2022-jp?B?MjFiWXRjTkFMcm1WSURFeFkvOVllS3oxS3U2US9jUEdyNE5pdWpleVZI?=
 =?iso-2022-jp?B?bTY3a0k2RjMvQXFxSlI5Wm9LQnhtVC9wTUpRUFkwbndQQ0oreGNxeHNG?=
 =?iso-2022-jp?B?MU1GdTF1YVUrOG5RWHNLbmpka0Q4a0xlbXQwZldsOXpFQ0s4STVKUDJX?=
 =?iso-2022-jp?B?M2luVVIwNEtxSVRMSUJEcGRYT0JndlVQbVliV3d0SjM0Z1RtMjhyMGQz?=
 =?iso-2022-jp?B?dlQ2UXdOTGMzMldPa1l2MzZlNjZlVndDSXdMcmgrblg2YmdPbURpc24r?=
 =?iso-2022-jp?B?cUt1RGg5WjVPR0hOeEZMQ29pbzFVejdlZ3Mrdk4xRVZIMjBRdjg0cVJI?=
 =?iso-2022-jp?B?NVp1akxISU02U0NCWGJMYUhFL05NMG1sR3E1ZFhJQTdZa2FtQk1pY1Y3?=
 =?iso-2022-jp?B?ZmtVUWwxU3RYYTVDdEFXNWp1cTFiK2FKTkhJN292R2hXb2U3MFEwYXJP?=
 =?iso-2022-jp?B?ZlQ1Nlo0UDB1ZVl2dmRJMmtjZ0YvdHBWaDBlTTJ2RjE5eDg1RGJnTmNO?=
 =?iso-2022-jp?B?NVo0WXRVTzFvazNlekhvTXlxWU9CZ2J2bytaV0xPTFVXVjYxZ3lOWHFI?=
 =?iso-2022-jp?B?M1hISjU3OVNQYU9ka2RYT1ZTN2RHbUpDcDB5OTFZMjYzRnRnYUZ4TTY2?=
 =?iso-2022-jp?B?T3RCM0xCNmhRSlUzLy9EYW1ua2xhTGpEc1psYms5M0hlZzBhZXpzR3pY?=
 =?iso-2022-jp?B?cGdyVGFEWWNTOURHMTVNenptQk8vVkRIN2FQVGRLa3B2ZkthVnVSTTlO?=
 =?iso-2022-jp?B?MHFMK05oVm00ak9UVGhqc2lFczZqU3M0Vm5XbUhLZXYzZmxFclJQTXlW?=
 =?iso-2022-jp?B?VXBMV3pqQ2hsc1FhMU9YTGJITDBCd2Vxdk9VYysxdS9MT04xcjVIZk1M?=
 =?iso-2022-jp?B?c1Exc3E4akR6aWZ1cVZYSUl1ejk1VWEwK05KYitIL0k2cFdGb0JiU1Ix?=
 =?iso-2022-jp?B?UjZiWDBUOVNNTnJvS0N3RSswV3dJL3laUXRodjNKaXFQRHZBRzY4cVF4?=
 =?iso-2022-jp?B?RmJtZ2hOUUZpWk1YMFRBcDZ1QnJ3SkUwTGFwamVYTXBidC9NWHhNSU1s?=
 =?iso-2022-jp?B?QWlndzRCdC9POEluNTJKMFRUNVZMa2x3V3h0bDhISm5NeFAxVWNaUXRL?=
 =?iso-2022-jp?B?Z2ZndnhlWC9vUFlyN3lubkVwc0RYSWpvUEYxSVUwRDRneWg2aXNBOUMy?=
 =?iso-2022-jp?B?SHJnMDByUGtmQUVMcGVxeEgrc2RsZGJjZzNpczU0WmxrNFk5allYMFVL?=
 =?iso-2022-jp?B?dy95WFRib2tTdXZQWUJvQnNZRzFHUCtCYmtOSm03Z0hPdEFRUDI2MHRO?=
 =?iso-2022-jp?B?eWpIUzlGZmlvYXZ5NlNFRHNTelEvZ2VrTU1PbzhCemZDN2ZzTzJwYm5U?=
 =?iso-2022-jp?B?UjB2ZXE5ZnE3a2RYZ1V5UTZyRERNMkxKNGZ6SjFVTGhqSWp0b0hZTkl0?=
 =?iso-2022-jp?B?K2JYVkEwVFAyOTVlaWtNQ280azFCRW1IQXhHRkJEbXhOYlR2dmtpcFUx?=
 =?iso-2022-jp?B?YmlMSm9JM1RkNkF1b1VNZlVDenJEaERsUjFDNFQ0YStsNEFValBrWGJn?=
 =?iso-2022-jp?B?NjVUcmttSmJSS2pFSC84ckNpejl3d3ZUa0luTXhtYitKa2ltUE9DSDJI?=
 =?iso-2022-jp?B?VEpoWXBFSm5WWVRyb1ZpQWF0ZkdrV1BJYStIQ0RiRUVodk4vb0dSOWZr?=
 =?iso-2022-jp?B?eUlGZ2x6K0NpZFZHYmVyUUR6ZnBVL1RlSzhNdW9NOHd5c2JKdzdzRmlq?=
 =?iso-2022-jp?B?Q0gvMFJiU0VHeVB4ak5xZlloWmFZOUxjVHJtQXJQZnYrSE4wb2xzR1VQ?=
 =?iso-2022-jp?B?ZUVyUnVSWm1qazdDV2R6c2kxSCt6Rks1Y3lLeG5PREg2SVpqTFE0SkF4?=
 =?iso-2022-jp?B?SHl2ZGV5VDNZL0hhN1JvS2NERFVJUXZHelBCbC9rS0xjcmw2MUNpcFJV?=
 =?iso-2022-jp?B?WHpZcS9ibmMrdG5GR3E2NDcxRWRmSU1EWTBpRWt0WjhDTHlFR0poNGZw?=
 =?iso-2022-jp?B?QkxPLzVHZy9KTzVTMVMxSytWRUovSzBZRnN5MVhzQlV2aExEQmRRbTdt?=
 =?iso-2022-jp?B?a0VJZ2czU0NhaitIVmxQak9ORUJJczVzaW5BNzhCdGY3VThFRVdOWFhB?=
 =?iso-2022-jp?B?c1FoanRrRis3aHdJMlJVZ1BsOUFzRUdmV0Z4TkdBTkR6Lys2ZE5yTzV6?=
 =?iso-2022-jp?B?cjQvZkNXeWMyMmdLSklzZWdLaFBNQXRJUWl5RUVQYlRJcHVkc3V0Z0pO?=
 =?iso-2022-jp?B?WEV1bHU2eEJ0N2FlSUY3a2tMSzJtcngxZHBFT243QWtzTk9hQURrL2VI?=
 =?iso-2022-jp?B?ZVBLeWJhOUZZQ1ltNlpoWnpCa0JFRVpsL1NxeUUxYmYxYzZGbFRSdEl3?=
 =?iso-2022-jp?B?d1ovcnZRcThESVYxVm5BOHRPNXF2Qmx6emdZM1FnNG5LeVVDYUxRN0JV?=
 =?iso-2022-jp?B?eFkvam9PZG1pR1UxM25OYllxUmloRE9NSFV1dz09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0032_01DD8D3C.07CC5A10"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB592895.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e23f80a9-60da-4860-1816-08df5b07bb4c
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 00:01:27.4184
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HrREi8YBoUHN8oumlCg/SJHfiub9cMpLdi7hG7qYY4kgAo1Gd/nl+T50x9rraTTV8xnlpRkTTEdtOfztD17PUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB292125
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_160139_594289_E3DF2EC9 
X-CRM114-Status: GOOD (  35.14  )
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0032_01DD8D3C.07CC5A10
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit


> -----Original Message-----
> On 2026-12-11 08:25, HAGIO KAZUHITO wrote:
> >> -----Original Message-----
> >> ppc64_vtop_level4() reads the page containing the start of each page
> >> table (PGD/PUD/PMD/PTE) into info->page_buf and then indexes into it
> >> using PAGEOFFSET() of the entry address. This is only correct when the
> >> whole table fits within a single page. For a larger table, an entry
> >> beyond the first page is read from the wrong place, giving a bad
> >> translation.
> >>
> >> This happens at the PGD level on ppc64 with the Radix MMU and 4K
> >> pages,
> >> where the PGD has 8192 entries * 8 bytes = 64KB (16 pages). For the
> >> vmemmap address 0xc00c000018000000:
> >>
> >>   PGD index    = (vaddr >> 39) & 0x1fff = 6144
> >>   Entry offset = 6144 * 8 = 49152 (13th 4KB page of the PGD)
> >>
> >> makedumpfile reads only the first 4KB page, which holds entries 0-511,
> >> and indexes it with PAGEOFFSET() = 0, so it picks up entry 0 instead
> >> of
> >> entry 6144. With 64K pages the PGD is exactly one page, so the bug is
> >> not seen, though it could be if the kernel increases the number of PGD
> >> entries.
> >>
> >> Fix this by reading the page that actually contains the entry being
> >> looked up, rather than the page at the start of the table.
> >
> > This looks good, but I thought of another way.  Is it possible to
> > remove
> > the info->page_buf and just read the entry size?
> >
> > It looks like info->page_buf is used only in ppc64_vtop_level4() and
> > each
> > page is used for ULONG() only once.  The other architectures read just
> > ulong size.
> >
> > readmem() internally reads a whole page after all, but the size of
> > memcpy()
> > will be reduced.  (Maybe it will not be different in time.)  Probably
> > the
> > code will be simpler, ones for the other tables (PUD, PMD and PTE) will
> > also be consistent naturally.
> >
> > What do you think?
> 
> Yes, I think that is a better approach. As you noted, page_buf is used
> only in ppc64_vtop_level4() and each page is used for a single ULONG(),
> so reading just the entry is enough.
> 
> For v5, I plan to:
>   - read each PGD/PUD/PMD/PTE entry directly with readmem() using the
>     entry address and sizeof(ulong)
>   - remove info->page_buf completely: the allocation in
>     ppc64_vtop_level4(), the field in makedumpfile.h and the free() in
>     makedumpfile.c

Thank you for considering this.  I think it will also be a cleanup for
makedumpfile.

Thanks,
Kazu

> 
> I will send v5 once that is done.
> 
> Thanks,
> Jyoti Gupta
> 


------=_NextPart_000_0032_01DD8D3C.07CC5A10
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
Hf8/VPzXAAAAAAAA

------=_NextPart_000_0032_01DD8D3C.07CC5A10--

