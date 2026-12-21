Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8692F606A31A
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 00:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mkz0Lils;
	dkim=pass (2048-bit key, unprotected) header.d=nec.com header.i=@nec.com header.a=rsa-sha256 header.s=selector2 header.b=IoukBEq8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Message-ID:Date:Subject:CC:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=31RDxJzvFYyt9y+eeNopniinI9PQtuR5TEfBH7J83P8=; b=mkz0LilsUVUjFNEonjjUGvm0iD
	+lxGvN8oEcESzTkYYDqZMgcdirKJyVn325WKHplv14DDCX7RVK4XKfTscJJa/uYwxTs/HFFNUbLqd
	xfy4SMQYbGBkKcQwm6YH2M5C+6zI2MDBh5fyy9RDE+FZYn/c27+JnAuzSqsDve4EjBTVfM7t4wpII
	bqUekDWPtgkDrAVO1TyWsbLeO1fT3nswJjiALK4bc4LoIFSjl+/Xdqnw1Y6vSw08dHjUiPZnzt2tK
	aZSxrh7lKKntxA1ufWwkoOOGo1Ysv2GydYt6TbFTjsgHj8dunsATGFyJOHpyeq0jM1lIP1M8fcQTF
	l82TDzoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfR49-00000006xhE-2aIT;
	Mon, 21 Dec 2026 00:15:49 +0000
Received: from mail-japanwestazlp170100003.outbound.protection.outlook.com ([2a01:111:f403:c407::3] helo=OS0P286CU011.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfR46-00000006xgj-3FHH
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 00:15:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LO+uJP2YCiuW+97N9I6+GUVDFiu6vhnIDCBwC6nyfQznrwi+tWpBliB5/2EXTTr7eo0w0A1qTtWrhpaPAPc9SN42DujRr9Uqf8ELC+Ta6/xQYks7ZlSIb/gH9PreOdspzftTDRrIDZw2TaHjXJjC7kJ/T35DF4yWR4GiD6hJ6NNPOeGDuIXjPfFgD2hkJXx5zjoaiFkeIDjQuupQf7ccJnTH6Ho8tpy9H2GI3gsJnU4fhuc01bennfpC0NvqvWEMIJXA8Tegg1zgUU1NqveuIovf3BMatF8AgeOmiEaoR2Ypza0fe9NgcltlrgKXumQ5Jt2AG7PzkTiR8zcu6D966g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=31RDxJzvFYyt9y+eeNopniinI9PQtuR5TEfBH7J83P8=;
 b=JP/OdGL/MM8zTt9zMsqTIFKzPvOBd/m0hACfUJve2kGGXjs1WSHD39/tY6ziyvDJe2tNGz8XgXjhYsqwFf0T5cbhsYWdKZPBREI+u6vC81NaVF1q3z4YB6a/nkE0NnUzL+7yz1KHAwvjU3mitu9ToeMDNSa4FnhFSJDFzwLZdy9EVM2PABKBhHyWvxQvGsRB0drS4KuHwWt635F0EuKVKMqKg2WR3qAaS6exJ3810o7sQqcVeFnxSu+E6z6iZZshGnJzsJms80+dD0GmBt/aK5jgJTSKrPJ8KglVRzqfBK8o1LEEq+V0DWONfUvAWblHTQXRP1vts2UK8RrOxlwO3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nec.com; dmarc=pass action=none header.from=nec.com; dkim=pass
 header.d=nec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nec.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=31RDxJzvFYyt9y+eeNopniinI9PQtuR5TEfBH7J83P8=;
 b=IoukBEq8LfsH0/C/2MXC6YvRuus/kTz+u4vojPjLIqRW+Jo1uWrdWhlJsKM5p3RTH1k+aZkISxMqD+aWX4Kn/KHZNKA07ySwORYjhJA0MBtpuLpyPtQKtwsYRqqHUyBTAWv3J5s/nu6oDaiqnDuQBA9GF9vtuhtkwTT61wJZ1gOObaabaViYiid09LWGybZrKfR6FV4P8f69f/hxv6B/01JSIgB4AeZa1Hb/yhiWQB6kvUE0/ueg0cYni6PdHpk6S0KQ2TJKTjDtznsxZtJtgmP3/nW8PO9Ho6G4hSAJRKv7tA3lRTLn11D5PqwHVKA3SaJ9UR4rdXEVHmUelT4PyA==
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 (2603:1096:403:913::8) by TYCPR01MB12122.jpnprd01.prod.outlook.com
 (2603:1096:400:43c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 00:15:33 +0000
Received: from TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de]) by TYKPR01MB592895.jpnprd01.prod.outlook.com
 ([fe80::8fd6:345c:ffb6:7de%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 00:15:32 +0000
From: =?utf-8?B?SEFHSU8gS0FaVUhJVE8o6JCp5bC+44CA5LiA5LuBKQ==?=
	<kazuhito.hagio@nec.com>
To: Stephen Brennan <stephen.s.brennan@oracle.com>, Tao Liu <ltao@redhat.com>
CC: "kexec@lists.infradead.org" <kexec@lists.infradead.org>,
	=?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
	<m-yamazaki2@nec.com>
Subject: RE: [PATCH makedumpfile 0/9] Improvements to makedumpfile extensions,
 plus userspace stack tracing extension
Thread-Topic: [PATCH makedumpfile 0/9] Improvements to makedumpfile
 extensions, plus userspace stack tracing extension
Thread-Index: AQHdj0qQ2oJ4BZ0o9Ey+EwHTXf2lqbdmoCOw
Date: Mon, 21 Dec 2026 00:15:32 +0000
Message-ID: <TYKPR01MB59289577F00768B667B37C4B7884592@TYKPR01MB592895.jpnprd01.prod.outlook.com>
References: <20260714004550.3698175-1-stephen.s.brennan@oracle.com>
 <7af7b171-88c0-4eb6-a18e-8e64fb4a71c0@nec.com>
 <CAO7dBbX---qP-Bqjza=z2HM4Nxn5+KtB-51WF4mvv++p666JYQ@mail.gmail.com>
 <87tsp539pr.fsf@oracle.com> <38980e2a-d303-42c0-81bd-ae25b52b94a8@nec.com>
 <CAO7dBbUcv5_OW8CJfzGB56U=PO3kbGkX7gz9-E4JEFFU+eVCMA@mail.gmail.com>
 <404ed232-6c8e-4112-b13c-6338156476d3@nec.com> <878q64cy7f.fsf@oracle.com>
 <04bbc82d-c9df-4b84-bac8-e7fd77a87206@nec.com> <87bj6iw3nf.fsf@oracle.com>
In-Reply-To: <87bj6iw3nf.fsf@oracle.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB592895:EE_|TYCPR01MB12122:EE_
x-ms-office365-filtering-correlation-id: 9767a252-cfc1-4d14-1350-08df5ef78721
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|6049299003|23010399003|1800799024|376014|56012099006|4143699003|11063799006|5023799004|6133799003|4053099003|18002099003|22082099003|261021121427099003|261102123227099003|261021133027099003|261028144727099003|261021123027099003|261022105027099003|261022113327099003|261022115727099003|261026135527099003|261026130827099003|261022075727099003|261102124527099003|261021135927099003|261021130227099003|261026140227099003|261026121527099003|261009223027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: vqhfoLPuPBou5DvT6J+ir+BMEdqIXszmfT854W8QBZCEMPR6az4FwYb9sT/qqLtoZL0PWJP52elUI6q6fSt15aHjuDB5Hcb9eVDewqb8gTAXO5bhdb9W1QL+rBmAJqLoSIkzgf5EOzZdjT/t03d+A75o7sxd1LjJjEk4QqWQc1Cz8+5ZdmiEZ5ZmtuesMq8seK+QWs4Whg6Zeba1fXPDW5fNghh8Vz/v7+qrQdEX1Ckfeuu5nOc1zuUgLBbz6UzsrTzzHt8W/bGmiWRdOH67Xd58O4Ww5EOwEjh5GOtp4jXfpbeyqybSraI6lyULMKoOyJw45/wB0BJyXa1ZIfHMUhJUzhv6qO0TsxjODcxPbAWFkBU16Pa70335RLpA5h5qPE2xFF105+k4mx1UXFil2n8TtB6T2PMPAuxJ/b/6WH5O7Mrs9GgNBjdNVrv3uKnwvgRdi3J/4uMJDFvL7V8W+7QLEckFsYsZ6iZDMxmuzk7Vjb1ryjxb5PXeuvzn7wcFnWNX/99bo23vQFVTPnMgG11Y9z8ZodA3scn+CTEtSWlJ4NiAXb+n4mrFlmMuZZAiXgZ4Krha7AoPSFQWjoA0fv3B5i4sDsB3vBPk6ChTuuGbdqV2uWxTzaQCsqZPdNZyqEvvrTdgLj6PoAlLz+OOErYDvdqJsmlhMuKQkoyHA3TBq0Wz2FJEzAprOkHfDEtrEcyc7Pbp8IMJYzIblfpkoSFoylj5bvaiRb3Ei7gd+XA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB592895.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(6049299003)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(4053099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261021133027099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026130827099003)(261022075727099003)(261102124527099003)(261021135927099003)(261021130227099003)(261026140227099003)(261026121527099003)(261009223027099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S25zbnFTdVpNL0JEVzU5WmZlNEI2TmtyZTcyd1QrUWJNR202aUtWZTlXbnYr?=
 =?utf-8?B?WFdXdjVBajI1TDVCeTkvNFRvbmZnZ05LazZmMzYvcC83dU1JUXpnTGxjNk1R?=
 =?utf-8?B?S1hlOSsrOWVIdm1yVmFaRktUbk9LVFBTc29vM1BvNVZzVE1wTXVyT1g0MVJp?=
 =?utf-8?B?R0JpVVRueFcyVE9MZzhTWVhyZ3VLRTAwbG9hVDBiVDVxZWtZckRNV05ZcklV?=
 =?utf-8?B?YTRWbGdBcjdGWUlHUGc5VWxGRFY4ZFZGOVdNMlltRlpOclZvZTBXcmYzd1lX?=
 =?utf-8?B?WFJnQzVxd0xxa2xWRWpzQ1VnMjdKNmdkYkxFQVMvZWVWRms0TXhtMG1zdmY0?=
 =?utf-8?B?SmpUdXlrYUVMbzhyN2dBUVN5bWl5MFE1K0h0Q0lsVHpxWUJRdkY0ZEpEa2pB?=
 =?utf-8?B?NjJJL0pzUW9rSjQ1TlBGQXVnNSs2UW1nMHpzV2U3a1FqOGZrK1F5ODQwN2J5?=
 =?utf-8?B?THpyVCsrbnhXSUJKcVQ3bnZXaXVMQngyWElGQzd4RXlXZnVWcGpiZWczVjNl?=
 =?utf-8?B?VTVmOVpTUTVoSmJoWjhOV3Z4NjVHOCtWYWhtNmtDUC91ZlJYS09wOTIzM1pM?=
 =?utf-8?B?WUR3bWZRV0Q5am1vODVEaWUzSEYvdlBUMWlVcUdUQUZIQUhCd1dFeHQrZkdq?=
 =?utf-8?B?Wk9sTFMyS1hmUTNWLzZyeUZoSHZCTzEza1lKcmphUEMzR1g3OG5jeDliMWU4?=
 =?utf-8?B?TzNvYVVCSnhUaDV2YnFZTEp6RXFvVEYwbDRPbTl6ZjRlSWM4T1ZxcHlTQy95?=
 =?utf-8?B?b1J4L01xSy9EOTNwU05jZ0xKdFhoV2RMejRXcDJCZnIyZ2RmN1Q0UHJDb3dD?=
 =?utf-8?B?Yk1uWXhsT014UndHZzlDU2VYUTMxSlhxK0t1bWdROWIvaTNmby9SRElDRjV4?=
 =?utf-8?B?NE1jWWFaOHovK2dKSGhoampRL296cmQ4OWJUTk9Od2VWRi9xeXNWKy9TM1Ru?=
 =?utf-8?B?TndFQTM5d1IySVBpY0RvZWp2enhGalRNVnBMVC9MdHVTRGh3bGF3NHNwSzdD?=
 =?utf-8?B?K254UDlYcFhmRjZna0dYZUhaaWJ3emFRdXVuaXVicFo2VW4yV1c0VHdDMDF1?=
 =?utf-8?B?TmlSNmRMUUxWbHlzRWpISDRDejZ1WHBMd2FQbitBam9LNGNYdnJEL2xyMklv?=
 =?utf-8?B?RXBYa2Vyd0tzMlorNlhvZVdpNEp0TW8wMTRPM0ttOCtRMFpoRHpRT2xtY2pp?=
 =?utf-8?B?NkVyTjdpUExqRnBWVHVZc0RuOWhOTUIzT01hdDk2eEJlVGJVbHhxd3VMbVJy?=
 =?utf-8?B?RTJsei9razJWc3p3c1BZM1FUT25zYTg1L3lqQWVTWU8vSDB1YkNZRHVIMm9l?=
 =?utf-8?B?LzNtNmZhU1FVSk11ZldTOUkvR0pYQWFvY0xwRmVleWFUb2srOHk2ZkJRZG9E?=
 =?utf-8?B?aGw0WTJSK0cyUGJKSFBEMjZZOFR1Y3Q2aXBLWnVrVk53c1Y2ZEU5SmxYMjdJ?=
 =?utf-8?B?QUp6TWcySklvMXljdUFSS3MvQ1ZMVmc5WmVsSG5ROE9mVCtiOUNVUHYzaWhy?=
 =?utf-8?B?TWdaR3NUYkxINXRCQ0pOUTRzOU5GZzhHbGJvUlR5aXV4Qmd2aE1UeFFaOE5u?=
 =?utf-8?B?TzdFejhJSGE0ZUpFWFF2TWc4eGxLS1pMM2MxSU5xUWlFZnRBSXd6TjVpWnBm?=
 =?utf-8?B?eHdGVG1HbkRBemdlcStKa0t3c05ZVjFBcFVIYkE5S3lYUTRKMVNaS0ZLUnd4?=
 =?utf-8?B?ZklSR0hxSXpFZjBOTXhWZERhbXovRDZWM2ZBUURWY2xXS0VVU2llYjMxUGFp?=
 =?utf-8?B?RjZwMVpxNHVyaHlrb1pkUW1kdEozT0lWS0ZycmZuTkFtbXg3K2NnTWhZbGY0?=
 =?utf-8?B?TGZOeG15dm90bmkxa21EMUpHRzEwVG1nb2N6SzJnMGVrOE10Y3lhV2VNQmhF?=
 =?utf-8?B?L00rQ1Q3eDczSnJUQkpxempPNlR4ZmJSNW5nam9IdmxHakRpR3h4SDZLTjA4?=
 =?utf-8?B?dStMUzlNekhLME1sVjdPOWpWNCs5Njc3cU9TMktiMmhhZ29xazRBdTZtUk1X?=
 =?utf-8?B?N2RvcHU1eGF4S0NndkV0VDQ4SDR1NGlNSVJyZGtZRVpmM2JWQUlhNXBnMkRy?=
 =?utf-8?B?RkJRa2E0RjhmQkplY210dFUwcm1yUUNpUDkwOVlmbUFEOW5FR2x1Z3V1Y3VG?=
 =?utf-8?B?OTFjSjN5MlVTSFhDSXpuaFVhbmpMU2gwUlFnRk5NdWhjNzAwenpYQlRhdVA3?=
 =?utf-8?B?RXl6cllJNUxDeWpIeFJLMkNTQUcvbnNXTkFyOFVIRGg2Zlg2STlvQXJQU1hK?=
 =?utf-8?B?RmVibXd3TGFmcnErYXZzNFozQk9wbDJZQ01PTUd4K1lOSDBYY3ZsVTdaVXM0?=
 =?utf-8?B?eDZ6cnpmZ3EvY3ZNYkc3dFVrZ0hQRXkzZ082VnVzRGRiRStOSCtRQT09?=
Content-Type: multipart/signed;
	protocol="application/x-pkcs7-signature";
	micalg=SHA1;
	boundary="----=_NextPart_000_0068_01DD912B.D39AC620"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB592895.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9767a252-cfc1-4d14-1350-08df5ef78721
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 00:15:32.6520
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e67df547-9d0d-4f4d-9161-51c6ed1f7d11
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: p7peniuQ7AfwqiFCKTKQ54DsHIxZDG10y+plHok/5EdlcLipkQHlM+ujAovEaEhfoQu3i3UCIXSpMmrKnr+L7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB12122
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_161547_170368_C9FD4537 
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0068_01DD912B.D39AC620
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable

> -----Original Message-----
> HAGIO KAZUHITO(=E8=90=A9=E5=B0=BE=E3=80=80=E4=B8=80=E4=BB=81)	=
<k-hagio-ab@nec.com> writes:
>=20
> > This Message Is From an External Sender
> > This message came from outside your organization.
> > Report Suspicious
> >
> > Hi Stephen, Tao,
> >
> >>>> Thank you for your understanding.  for now, please let me know =
the
> >>>> information of your extension once it's ready.
> >>>
> >>> Please check my extension link:
> >>> https://github.com/liutgnu/mkdf-extension-amdgpu-mm-filtering
> >
> >> I am working on creating a Github repository for this within the =
Oracle
> >> Github organization for our extensions. This tends to take a while =
for
> >> approvals. May I share the extension URL when it is available? In =
the
> >> meantime, you could use the URL of this patch series (or the v2), =
which
> >> I'll send once we resolve the discussion on Patch 4.
> >
> > I've updated the wiki page.
> > https://github.com/makedumpfile/makedumpfile/wiki
> >
> > please let me know if there is any update or issue.
>=20
> Hi Kazu,
>=20
> I know it's been a long time, but I'm happy to share Oracle's =
extension
> repository:
>=20
> https://github.com/oracle-samples/makedumpfile-extensions
>=20
> I'll be maintaining that going forward. If you would place it in the
> wiki, I would really appreciate it. Thanks again for your review & =
help
> on this feature, it's been really useful already.

Hi Stephen,

thank you for sharing the repository.  I've updated the wiki page.

Thanks!
Kazu


------=_NextPart_000_0068_01DD912B.D39AC620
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
hmeAWkQGAAAAAAAA

------=_NextPart_000_0068_01DD912B.D39AC620--

