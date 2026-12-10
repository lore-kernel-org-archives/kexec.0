Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8E8606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 00:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0awHkzh/;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=QCGn9Ipb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0qAtxzS+X8FVLep9TW0rYpyJ7Q/mnCmn0FQA4ZqEMSI=; b=0awHkzh/ZoFB2XfgqAgoE5omSw
	7zemnuI5aBkoM9rMQaumnARAtCElJzN2w5wirIuTonc6WVoU0FVCQIMpaByYhA+hVEg0CdmgIkm1g
	nOse6grI2NJhRT5RkjNhWi+F42eTWa6V9LjKlJMwMlAdwBIyA3gRO6Yxs+B5uMw5suConC3Uxvt3h
	JYpTvQTTbZvZnLoleLegmkrUF0H3ysLdJ+2uLeW5y9i8oDCCpItinCNcss5AV2vQX4OKQJSL95mfE
	u96FahcGViR2kO8/WikRge8NaRjQJp4FQxsa1vo2+CQESm6n29aul8uqgrcg1nvHmnTomlBMDoK1f
	pNW3Y2bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRma-0000000DUNN-1iig;
	Thu, 10 Dec 2026 00:13:12 +0000
Received: from mail-japaneastazon11011011.outbound.protection.outlook.com ([52.101.125.11] helo=TYVP286CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRmV-0000000DUMu-3tRy
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 00:13:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uIfw4xsGLpuNE+XNL4etjKhCdwbZuxw16Bidut4DKgirbiCUwv6blXZHFzGBbcf8W0daq7k/6ptoK3BZfmUvO2Eptgf7uLzC3dzRsPBHk1/Um+h9Vd8a6BZoOSl/jn9Yu8tVGtv9krH/rPI6KNv1HNrJCPknAqUKsgISsLT64utRXR8NM2+9BCFoj99VTq01Z5xzVjnzPyP+69bg0G9rFllEZOwcAjNA5vJr7+U8i7nn1HFN3nTl7oQ/bp126IB0ZzwoamFzpIcMCrmdoSda8BlPK1egoFH6QtkTagWf3fva0NZjK9RqOwwNAvbuhnGxKR0HCTzWwAtIEyVB6gFcIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0qAtxzS+X8FVLep9TW0rYpyJ7Q/mnCmn0FQA4ZqEMSI=;
 b=LlbkCc4avdfLkgwUjBMj+Pvys2fiGVU+hhVmzxyFbqzIoK/foN7cq+KjR8RuJnKQBGXpZSJOLxD5fTgWTCBHZGzJg6m63NIpsXankK4Cly6qIkCwK/K7i9ThMGwhMtp0ULaMTFkLAm4EQNXoSfpYIKwRzk4ysK+xpb7lANhDM1jB+VjPUKgliv/8uSSXFOtZxIuz0LcTIfMe2t7/isGSeqGIRpaeyzS08is/LVDL1QflN3cErcWhvLYVYehNF/JbXb+MdzAlbmC8HNH5+EdYdJenTrhkUqpjQs0NvfGBM4N7u0gr45n+IHYnUEcZ/HLSODWWp/uTYLSUzXs+ihPQJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0qAtxzS+X8FVLep9TW0rYpyJ7Q/mnCmn0FQA4ZqEMSI=;
 b=QCGn9Ipb6mhDSop6oCx1p3w8mNT40zk7XdE0AasDusCBLwCGOIAHM7PE92h9oVMJLHR7ZmIhB1Vtokur7VjXo73lLwthMxcjYdbv9iaqx+numg+gsp2yVeYNPTAXvFW8lTUAfbu0GqVTM5Ucec6rv4EIcNVM0bfKCrXYx3qFYKYmTUJn7r+L+qTiB8SWOPha5/Jx/fSxiaTCTiH6k3t7vIORk1v0+XB4tStdAxBfK82eFut6zOJPEt1NhJwrexZKMzhGrw1Zfyq1Q7y+IaDReaEO0dy86wcK4/Xl3ERtRt4fBdW0KFQYapT7zmyCxWfN2dlIS8HjY8X37Cu71N4yTw==
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 (2603:1096:403:913::8) by OS3PR01MB9430.jpnprd01.prod.outlook.com
 (2603:1096:604:1cc::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 00:12:47 +0000
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de]) by TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 00:12:47 +0000
From: =?iso-2022-jp?B?SEFHSU8gS0FaVUhJVE8oGyRCR2tIeCEhMGw/ThsoQik=?=
	<kazuhito.hagio@nec.com>
To: Suresh H A <Suresh.HA@bmwtechworks.in>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>
CC: =?iso-2022-jp?B?WUFNQVpBS0kgTUFTQU1JVFNVKBskQjszOmohIT8/OHcbKEIp?=
	<m-yamazaki2@nec.com>
Subject: RE: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Topic: [PATCH] Fix resource leaks on allocation and parse errors
Thread-Index: AQHdh89GoNxmpYNKOkO3KZWX4R+sVbdVX+ng
Date: Thu, 10 Dec 2026 00:12:47 +0000
Message-ID: <TYKPR01MB5928951B0CC06CB9A8D085C46384542@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <MAXP287MB42402256CA11C2CB09700E87EE552@MAXP287MB4240.INDP287.PROD.OUTLOOK.COM>
In-Reply-To: <MAXP287MB42402256CA11C2CB09700E87EE552@MAXP287MB4240.INDP287.PROD.OUTLOOK.COM>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB592895:EE_|OS3PR01MB9430:EE_
x-ms-office365-filtering-correlation-id: 79769473-a1e3-40f4-ef0c-08df5652520e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|6049299003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|11063799006|56012099006|6133799003|4053099003|3023799007;
x-microsoft-antispam-message-info: +C9cCFuOmS6MvIlIO6adyYJ4OT7dgRB5yuNv6PDccaBOVczAKgEtGSrWVY7LRJqKmGG7ezd6+DfYRhTho4d6tTBZSmyvV6VeGLJJa4A2m4394f5jYj288OLIOZdBM76cd06eMsGqfHoSATOLZj0HTYcF+lJ8d6w+d8uELfGL6bXgvZ6yIpiKb+Qz3NxaEVbh5WWwC9ywA6axqJ2bdJ5lZFw015R4WSu40EdvxgvYNU9m73rBZWIAqJSc2WynT98fAESYJzavZdPoI0Iqs0kxA6pvjH9XrTEpx3qqRl4AFc/mtciEKaQCd+IxjQP2svq7DEAu3oSmnNkKzElyxdtaHT9w3ytvngmtTt+9ihrgM7oWUwCr4JhAqN85foz5ZyYwwtxE/rxSJRuvR4pBzJJYb4mFrzGJU9c0Gb3QdQLSdtoYNt24vQn1jDr0UlmoOdxujIz9v2X7kLnC3N+LQ8ViSW7ElI0VGaxm3Wvk9rp6nSI/wPjzuYOpmLP8MvRB82eC552bn5nacnp6KfgFXuRc52oIMiDFimOg5H1WtGYXibhBjPcBMsC8ixc3i1SmclPSZ6dZ7JRxSFlSZnJWYxynGRNhCLZpcxIlJzHcMXAnNxQeVvL5t7e0gTSrCBGWAjF9UK5glHJVLiJMO/Fv+UWUbs957mnz7ixDFPRK5oogD46escGVc7hTNn3qzYUN+FUcb95vt9OXaAf3MtMh/JPhMMt5WgeEdtXxZVT95C111as=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB592895.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(6049299003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(11063799006)(56012099006)(6133799003)(4053099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?VjRpSGErQkk1alM4aFRJNFFsWnlpSkxEQXcyM2VQellZcWdpTnU5bnlW?=
 =?iso-2022-jp?B?TnNIUDVNWEd6czlVQ0JudmNXSEtkZ04xTXJlVHlyRzdtZTVuYWs2cEpn?=
 =?iso-2022-jp?B?VFR5WDFUdXNLR1dUZTlnRTZ2V3c5WTNBbGNJZWg0VjFUbGxubjFqTTBY?=
 =?iso-2022-jp?B?QnRia0RoN3hET0VYNDBnbkhGOXYxblV5dEFLMURFcHExQUJOTW5MMkVP?=
 =?iso-2022-jp?B?dWFRNDgzTjBjRWJCaUZ3bnNNR1VFWmljU2VmZ2lKa3Q3Nnh2OWRjVEh2?=
 =?iso-2022-jp?B?NDhTc2w3NWMwRkZqTzBEbEhxVFVMSVNxaW14Z29ZMndNbU1DM082d0tF?=
 =?iso-2022-jp?B?a3BuazNOWGhFaTZTNy90eWlXZXVTRkw1QnRXR3lGSW1yNm9iQlg4MjVp?=
 =?iso-2022-jp?B?UklnSmhiVnNJNTF1UWw0c2krS1NwNlh3b3VMekNmVmNIenN4bGlsdGxv?=
 =?iso-2022-jp?B?ZmZ3K3hXcHcxOHNVUUNhaVZ2Z3hOQ2xlTWNCMWtUNFFWbVJOY1FsdlY1?=
 =?iso-2022-jp?B?RUc1YlpkcUhDTjIyeCtiRjgyNk9ZNHZ6QzVhL2N4dWh1NDhCZzZ2OEhi?=
 =?iso-2022-jp?B?UHhPRjB4OGZQbHo1bnQ2ODRTejljNVlKWTdpWUZabzZnNnVHNGU5dVhj?=
 =?iso-2022-jp?B?a25kdHMvdFhMaUhRVVorODdPQ3ptTWFFd0ZmL3FmOHFJcWxIMmFieG9t?=
 =?iso-2022-jp?B?ajFrSVpEeXFpMFE0K0p2Rk0veThUbHplSnJ6MFhaY0FXL1ljQ2lLdXFN?=
 =?iso-2022-jp?B?YmdDMGFaWlBUVTBZak45YXN6bG1XZDVjbDVIVmsxNThmZG5jS2tyeGRD?=
 =?iso-2022-jp?B?cGNYRjBGaHRiN2RQbzhqNHFaOEczanVzaHozZTVDd2ZwUXBXZWluRXkv?=
 =?iso-2022-jp?B?V2ExMXJzVUd6a3hDbFQ5SjBLMHUvM1UwZ3M4TTA0QkNwV1FiSTJkY0FF?=
 =?iso-2022-jp?B?WmxFYUEyc05QTVVvQUVBbG1Ca2IrdTg2SGxiVEIwZTY3aUtJdSt6MEFF?=
 =?iso-2022-jp?B?SmZ0TDhsbVRYdStVc2tRZENPeFl2Z1JIWEdxNHdGSk9EbXBwMEFxQjNr?=
 =?iso-2022-jp?B?MFJuaTBUSHJZdWNiUzJ1NFp5QTVjT0FlUmcxM1FKY2xVeDA5WjRobXdT?=
 =?iso-2022-jp?B?cUltS3ZnZGxRbnNOUURFSVBSNjlRMDFsM2FnZjV5eE90RmZLM0tlVHA4?=
 =?iso-2022-jp?B?MWNHZ0NhY2ZkOVJOM3dBbkkrUlhIQ1J4eUgzYXlpeUQ2SklCYktJTXE3?=
 =?iso-2022-jp?B?M2lhVEJtZFVpQVA3Zi95K0cxQnpzWTNBTmk2ZmdGNEtoS2ZMRGdUenU0?=
 =?iso-2022-jp?B?Q2hKWHJsdHdHYmY2ODd0MjIwL0tsVVVZUUNTSDk0bnowREtlSFJrdnV6?=
 =?iso-2022-jp?B?TGYvTFBQNlZNRWJUZTN6cUV6TEtMczE3dDNBM2c3WmYyd0oyeE1vRy9n?=
 =?iso-2022-jp?B?UXRVb3RQWG1lbXB2bk9HQ2MySTdMUU5SSDVoZFNjSWxiRWdXeDg5Z0JL?=
 =?iso-2022-jp?B?L3h2OXNmRGRHVU5ncXQ5Q0hpWnZTaEFxajlzam5iS0FyazFPempoU2FU?=
 =?iso-2022-jp?B?aFBHSk5ZRmRHVVJWV2swUkVjTVpHT2lpLzdBNStaQzV0cjVvYlpjMnhh?=
 =?iso-2022-jp?B?enN5bG1zTzRMT2RIQlBqUWdIcW9yTlJtQ1o3eUhEM1V3VWp5OFpob2Vn?=
 =?iso-2022-jp?B?MUJ3QnV5WGNiSEJNcmJHWEhCUGRpOHlva0M3S1ZRMUV5TWh5L1ZSbk10?=
 =?iso-2022-jp?B?dHRmOWZISFIrNWdidmxnUTZJNlV6bzUwYmJVR1dsVnozbTExNW5uRlc4?=
 =?iso-2022-jp?B?VjBkQkNrdlc5UHd0ZGRuRlh4dnJTR01hZ2FOTzZwY01Ia291cnF1K0FE?=
 =?iso-2022-jp?B?TURsRjJIcWRsbWFxOUZtOU83ODRXMXoyUmtDQzNwdlNNRWo0YUt0TWZh?=
 =?iso-2022-jp?B?VmhVRWVnZnJWcE5qc2RVODViRTIrSnZoeG1lNzBDRVI2aHh0K2g3UXdP?=
 =?iso-2022-jp?B?QjRpamdRNlJtUWdTSTlhMW1nRmRHdEF4ajdobC83UFdmcjIwd2w3aEM1?=
 =?iso-2022-jp?B?ZHQwRjJ2elR6c0Q0UlhqaDY5WDcyVUZuMjUybTk0MFZvWEtCV1dKbHBi?=
 =?iso-2022-jp?B?aXRqZWZLcGp3UVZVUGpQNm50Z1J2azBWSzFxSExIZVpBeXcrOXZySFlx?=
 =?iso-2022-jp?B?OUliWXBXVDhQMnludHB4MDlFSk9lSC9ISVFGKzhHNFB6REJTdVFUbVpY?=
 =?iso-2022-jp?B?VzVxNlZWdG1KRjN1bFAyQWh6OXBkOU5MK1ZiZFFTWnIyRWhwZzRoTE9x?=
 =?iso-2022-jp?B?eEQ0NGhWVENCOFVlRE9lc2lXNmNVUnl1TjNpYk12ajJNVU50Tm1VYXAw?=
 =?iso-2022-jp?B?LzQ4M0hpc0VJZVFIQlE4SEhvMkRHNHFuUHd5ZW9hUEJxTGh3UkJlWlN5?=
 =?iso-2022-jp?B?SHk1Tml3MzRmVWM0dTd5c0xBUmh3ODRMaFBobFQ5bDRDaXVjYnhscmda?=
 =?iso-2022-jp?B?c0VZQ3JEL0k5a0dXNGdLeXU1RVIxaEhjNFA2dz09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0052_01DD8886.9E2960D0"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB592895.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79769473-a1e3-40f4-ef0c-08df5652520e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:12:47.3819
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Qi2eJgK94heXPrMOFPnMj1RtbKeXIzJKfZH3/8i6i8S2EpwZFGTBjvG09X2vxOS+ZE2RXX7p1ZOhQ3DAE+3wJg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9430
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161308_338670_3AD98BA7 
X-CRM114-Status: GOOD (  26.78  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0052_01DD8886.9E2960D0
Content-Type: text/plain;
	charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit

> -----Original Message-----
> Hi Kazuhito,
> 
> This patch fixes several resource leak issues that can occur during allocation failures and vmcoreinfo
> parsing failures.
> 
> Summary of changes:
> Free the bitmap structure if bitmap buffer allocation fails in initialize_bitmap_memory().
> Defer assignment of info->bitmap_memory until valid_pages has been successfully allocated, avoiding a
> dangling pointer on allocation failure.
> Preserve the original buffer when realloc() fails in write_eraseinfo() and reassemble_kdump_pages(),
> allowing it to be properly freed on the error path.
> Close /sys/kernel/vmcoreinfo when reading or parsing its contents fails in get_sys_kernel_vmcoreinfo().
> 
> These changes improve resource cleanup in error paths and prevent memory and file descriptor leaks.
> 
> PR: https://github.com/makedumpfile/makedumpfile/pull/22
> 
> Could you please review this change?
> 
> Thanks,
> Suresh H A

Hi Suresh,

Thank you for the patch.  We have some tasks in our queue, please wait
for a while.  Normally we use this list to discuss, so I paste it below.

Thanks,
Kazu

--
From 6bca734b4da2a19f86f51f7db96658b1571b72ee Mon Sep 17 00:00:00 2001
From: Suresh H A <Suresh.HA@bmwtechworks.in>
Date: Tue, 8 Dec 2026 13:09:42 +0530
Subject: [PATCH] Fix resource leaks on allocation and parse errors

Free the bitmap structure if its buffer allocation fails. Defer
publishing the bitmap pointer until valid_pages has been allocated,
avoiding a dangling pointer if that allocation fails.

Preserve the original buffer when realloc() fails while writing erase
information or reassembling split dumpfiles, allowing it to be freed
on the error path.

Close /sys/kernel/vmcoreinfo when reading or parsing its contents fails.

Signed-off-by: Suresh H A <Suresh.HA@bmwtechworks.in>
---
 makedumpfile.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/makedumpfile.c b/makedumpfile.c
index b21917b..706d17c 100644
--- a/makedumpfile.c
+++ b/makedumpfile.c
@@ -3995,6 +3995,7 @@ initialize_bitmap_memory(void)
 	if (bmp->buf == NULL) {
 		ERRMSG("Can't allocate memory for the bitmap buffer. %s\n",
 		    strerror(errno));
+		free(bmp);
 		return FALSE;
 	}
 	bmp->fd        = info->fd_memory;
@@ -4002,7 +4003,6 @@ initialize_bitmap_memory(void)
 	bmp->no_block  = -1;
 	memset(bmp->buf, 0, BUFSIZE_BITMAP);
 	bmp->offset = bitmap_offset + bitmap_len / 2;
-	info->bitmap_memory = bmp;
 
 	if (dh->header_version >= 6)
 		max_sect_len = divideup(kh->max_mapnr_64, BITMAP_SECT_LEN);
@@ -4017,6 +4017,7 @@ initialize_bitmap_memory(void)
 		return FALSE;
 	}
 	info->valid_pages_num = max_sect_len;
+	info->bitmap_memory = bmp;
 	for (i = 1, pfn = 0; i < max_sect_len; i++) {
 		info->valid_pages[i] = info->valid_pages[i - 1];
 		for (j = 0; j < BITMAP_SECT_LEN; j++, pfn++)
@@ -9291,7 +9292,7 @@ write_eraseinfo(struct cache_data *cd_page, unsigned long *size_out)
 	int i, j, obuf_size = 0, ei_size = 0;
 	int ret = FALSE;
 	unsigned long size_eraseinfo = 0;
-	char *obuf = NULL;
+	char *obuf = NULL, *obuf_temp;
 	char size_str[MAX_SIZE_STR_LEN];
 
 	for (i = 1; i < num_erase_info; i++) {
@@ -9316,12 +9317,14 @@ write_eraseinfo(struct cache_data *cd_page, unsigned long *size_out)
 			 */
 			if (ei_size > obuf_size) {
 				obuf_size = ei_size;
-				obuf = realloc(obuf, obuf_size);
-				if (!obuf) {
+				obuf_temp = realloc(obuf, obuf_size);
+				if (!obuf_temp) {
 					ERRMSG("Can't allocate memory for"
 						" output buffer\n");
+					free(obuf);
 					return FALSE;
 				}
+				obuf = obuf_temp;
 			}
 			sprintf(obuf, "erase %s %s", erase_info[i].symbol_expr,
 							size_str);
@@ -11386,7 +11389,7 @@ reassemble_kdump_pages(void)
 	struct page_desc pd, pd_zero;
 	struct cache_data cd_pd, cd_data;
 	struct timespec ts_start;
-	char *data = NULL;
+	char *data = NULL, *realloc_data;
 	unsigned long data_buf_size = info->page_size;
 
 	if (!prepare_bitmap2_buffer())
@@ -11516,11 +11519,12 @@ reassemble_kdump_pages(void)
 
 		if (SPLITTING_SIZE_EI(i) > data_buf_size) {
 			data_buf_size = SPLITTING_SIZE_EI(i);
-			if ((data = realloc(data, data_buf_size)) == NULL) {
+			if ((realloc_data = realloc(data, data_buf_size)) == NULL) {
 				ERRMSG("Can't allocate memory for eraseinfo"
 					" data.\n");
 				goto out;
 			}
+			data = realloc_data;
 		}
 		if ((fd = open(SPLITTING_DUMPFILE(i), O_RDONLY)) < 0) {
 			ERRMSG("Can't open a file(%s). %s\n",
@@ -12044,12 +12048,14 @@ static int get_sys_kernel_vmcoreinfo(uint64_t *addr, uint64_t *len)
 	if (!fgets(line, sizeof(line), fp)) {
 		ERRMSG("Cannot parse %s: %s, fgets failed.\n",
 		       "/sys/kernel/vmcoreinfo", strerror(errno));
+		fclose(fp);
 		return FALSE;
 	}
 	count = sscanf(line, "%Lx %Lx", &temp, &temp2);
 	if (count != 2) {
 		ERRMSG("Cannot parse %s: %s, sscanf failed.\n",
 		       "/sys/kernel/vmcoreinfo", strerror(errno));
+		fclose(fp);
 		return FALSE;
 	}


------=_NextPart_000_0052_01DD8886.9E2960D0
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
ILm4PORLAAAAAAAA

------=_NextPart_000_0052_01DD8886.9E2960D0--

