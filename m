Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A219E606A33C
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 08:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R2NKLxz8;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=vPxdWnN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dBrLCNz8CsCdoXUyfnWSt65EPB31nXLbYXdk3jpEB3M=; b=R2NKLxz823lyLAnjDrQwVnhJVg
	yvnJjgaF9a7CiJ9rp358aNGZAokVnpfaVjR77obYXyAgxLdZdYLo1y0Nrk6Vy9X+o4PX8QuPBNHxW
	cymabUgSr75mZu/U/TY/CzqnuWnGHujFyzoQrD1EetO7H/S07snAJ9vDWuYRZVvCwDCQkCqQnp3/R
	FPLPlZYlh9IH6FW6w0xfRCR4ceuYEMXiZKvpMUwf99PADD9TJscdrQZmYOJKy0t5veambJssbVbNI
	LHUvCmfnrVpRfC4JdbFbOqNlkNQqMogDN3fD7UBLTUgp0QiTQQ5P2BDmPsv0D3YgsICikp2YYxfRJ
	fv8/l1Qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27K-0000000DpsH-1Q4t;
	Thu, 03 Dec 2026 08:24:38 +0000
Received: from mail-westusazolkn19012050.outbound.protection.outlook.com ([52.103.2.50] helo=SJ2PR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27H-0000000Dppk-0ioT
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 08:24:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nYDEH+SrPdSbZhjJqvGbIhWACZ3NKRBUsAW7NPYFjRN4krFFhfksSDqu08bg78hn2xhVDLFiQARpsrk3gSznEJV9yoFckTdzY5iXksP8S4YzJv+cLweSsYnrbBSEPDvYzJkPOdInsy0STrFAw11R32yiB8V/USwmvDHw6JnxvgyBHEN2BXvCUDKrxmSQ951HAW4jwDb7DnT9eKA/XmKw3pEZSVTINgWG8eE/9D2HZ9u8WYitRzIzHouTbsOEsRnwi/1WMwnXeposDNWBFW6Smdld149z4rkY7bWjnKRRr1mdZ7t9yJqB9e+OKT6UrUvKpwQyJy/OrPIFF8oD57RXZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=dBrLCNz8CsCdoXUyfnWSt65EPB31nXLbYXdk3jpEB3M=;
 b=mD3KqUrFC6D1bjIeIp6ykfZLoPTIWzn3FWZc3MifgIUxxRL9jPHzQyO3CZU4lNbutyYl00mefoLHM1gO2RAkBHZcdBFrIqloUOjmuxHWnJga6aYugPiWgthLaJVDgOyxWml35f2cHte9wzeMVoXawbDaPUBCUqQxkEVyz0GtXKg2q4kToMeuu98MDeU9LHcq0YrDAY9FJbj4wOFg2UynErigj5RvFA1wbwzQCtCBwDlbYlGbX11iViSbXA/QTUwoB7sP/nahex8Z8x4JZApOOtLBTOsxHVfD938hIeuRdKrLlgLq1Ipwe35l5+/20am/Kz1Ehguz/WLaswkRYXNmUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dBrLCNz8CsCdoXUyfnWSt65EPB31nXLbYXdk3jpEB3M=;
 b=vPxdWnN24ccOGyrdlGGa86XmUNrSWY/MNiJjjTSupp55J6RfQc7jXxFiXAK5PpOvQaNgEbFrafl3Sp4UMQYuPJ89oXAkJp0o7hZ3lq8/9tksHSEi8FB1uvwqP6iWYXPapCli9B2Hm0K8sfVPDejwcH/muciM+Zr3B7LOnDvjvDBoUio6t1W1vAmiQynu5s7jJVe8b7CCUXzBAHd6jtAawT26x1n/psB1YtgD3Te0j36yc5upmUqcvGkeVMvbcXMprr/jzHjGoK3LjyUbj9Ywlv9E+UiuyywsQLd7dyyU3IgdS3lXEAbc4K9dmNu4SB1irrOWv6Zr0/hOe4Cs6PgPfg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by SA5PR05MB998314.namprd05.prod.outlook.com (2603:10b6:806:476::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:24:30 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:24:30 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Andrew Morton <akpm@linux-foundation.org>, Baoquan He
	<baoquan.he@linux.dev>
CC: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin
	<pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, Dave Young
	<ruirui.yang@linux.dev>, Coiby Xu <coiby.xu@gmail.com>, Sourabh Jain
	<sourabhjain@linux.ibm.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/2] crash_dump: free dm-crypt key description on release
Thread-Topic: [PATCH 2/2] crash_dump: free dm-crypt key description on release
Thread-Index: AQHdgv+3Rq2TdfRxK0ySLLpidPULPA==
Date: Thu, 3 Dec 2026 08:24:30 +0000
Message-ID: <20261203082429.1165573-1-x-professor@outlook.com>
References: <20261203082410.1165407-1-x-professor@outlook.com>
In-Reply-To: <20261203082410.1165407-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|SA5PR05MB998314:EE_
x-ms-office365-filtering-correlation-id: 8d8715c9-3fdc-43a8-d2a2-08df5116da6f
x-ms-exchange-slblob-mailprops: WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRVvtPLr03iFDagYdnmvytqy8nHbL+EpSIGky0iKjulMx9zszV1WpWP4pWnF201EA4M4XEFJWNKfRHkc5UaITwNn4h80/LT+03Bce0sYD1PvPnerAVXkolfSJzON51Pe25JU0QOM6obkMcABfCTr3UFHaCZR9NyuzYDmJiAk8KrDzmUCipHUOM1SdCUKt2H69vBktd1KhqhXatSSRQ2U5ZyWutYSwj7tM0mYYwnA5Il+54dtEk5uRGVurjnWZcl7fFVHQibJ/nPedEi569TSepaSXg4JSrIQkoVGJmM8/NCFdMt08H2Z3/o0vSkuFe97luTCwOvgwv2Bn6ydUE5COtbJ0G6KBxzSqj10bgPYMTSMw7hfvn6p25AHbZ/1uTxHPSHXdMdWbAW7YPtUDWMoU3PqeIZ20Lmjy+lUm1cn6y4BCS+WvEyEKbhO1jbXzCmlPylHQ2LBc4+KtH7jZ9f53V6ftQmpMAec+BGFQB6VW/q/9UBpJ0N5VOGmLGQ+VsYgyneEVJglIMzfWi9NPDTIrH9Sa1lfwLDudUSmacwDxfytMpIuopY6BZzGStfRxAPkExcKRlxcAEfngk3roBOM48D8Z8bHi8UkIxnqucdyFDHiojFtJ1X7MHRjroF818KBqz1kjCXLO3zdMYXahkxl2JpRsOhpCJ/AUBNUzBRPVtPstFeCJsh3JooiHtqJoca9vlx3nbVFraVnnPF1ICAD0GzzoGLM0vtTeoJRSXnnF9XaE=
x-microsoft-antispam: BCL:0;ARA:14566002|25010399006|31061999003|4140399003|51005399006|24021099003|8062599012|38102599003|19110799012|8060799015|15080799012|22091999003|24121999003|11031999003|12091999003|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?1HLFOv8ZfxN3MqJQyg1+G7gIH70HuN3LM74pZRWQmDEYhC2TGO4cOdkheM?=
 =?iso-8859-1?Q?nElOe5+L8WdCqwjUZbcQcKw5roLlTv1RgkhbSd3RYNuRd1I5tkL2yYWwCz?=
 =?iso-8859-1?Q?jOcY0FyVCZCiA4aN/eda3jPg0c1VOe7X4HrtFuIom2OmOqVvOew2lQ033S?=
 =?iso-8859-1?Q?99ALVRjcLjVSY/VnS9wuJ0tAugN/wn48O82NMEHnVEA02XzJGeuvwvdXUO?=
 =?iso-8859-1?Q?sXMlNPOWbSPuHK7EkS67Q+qMvWZ4XEPbdEvYGsYEBzvFhYSOH2TRJdhY1W?=
 =?iso-8859-1?Q?qRinUqiZWXljpdtHIlgGJ7CuwcyWI8a/15OxLQBTaa7MEzYuuwyL/7XRhm?=
 =?iso-8859-1?Q?fZ1xPTTyJfeNxuk9r9/CpaNjaf/8dXctWMjAU7ZGi9OWM0LSxqoqvn2Ngv?=
 =?iso-8859-1?Q?FJnm+jojpEXno3BA2nUd/i4pS8aYO6LO/fU5859I1Ori5+3q5yLQ7vSGvw?=
 =?iso-8859-1?Q?lmxg2HzeeMyXABsqBIaurHCoer1h1Qm0RMbJZhLAp2TEmeOZIDsP7O0Pu3?=
 =?iso-8859-1?Q?OZRZaCUA8U9FTmzuXYWHJKZIkIq2hMOELVIwLUgyGIS/Dp8i6rvQ7q66Up?=
 =?iso-8859-1?Q?KdfrgnHWk9hXDm6bqkeuUbW+3FkgUIG9fndT2GZfYkjObHRnUVKkmeMSR6?=
 =?iso-8859-1?Q?zWprytqun+uVKTA2fezuaizPevX066XBMYdl6IBmN0p5P53S3PKsmVyeMV?=
 =?iso-8859-1?Q?ubHKGL6Bb4juWkSNZPrEaJLV6uuwSqTnmnd+g19i6ZFx5GysaK9+DmeqdA?=
 =?iso-8859-1?Q?XoXq7297vpYW6gY8xl4WVRnYqevUpNLnBUwUY1y0TVUWsNQzlDA/SAkBib?=
 =?iso-8859-1?Q?TEQyw5iGwyBU9M0XEDKkukl8SrSvRpTvYH/RjvWM8NlHL3v+A9PdgPyeuK?=
 =?iso-8859-1?Q?StIuAnR43VNcw87v2oHwLtIfjvAbUcK0/3iImpLO1Ugo1iYveay6lGSiwO?=
 =?iso-8859-1?Q?qe/VwTXppTkvdEPsYTq7hKnSZ7acaPbyASwRRzpiNaQQrhW2LKhWY4lsDd?=
 =?iso-8859-1?Q?dWiU3GLPMH1jds+5ZlCZ3+PUyd70HPJ71fW1lQYZ7wzYDu1Dlk8OuETF8S?=
 =?iso-8859-1?Q?FgyL9S9D6fIRDF+FTqLLLxshdZyb9cgZt6HmYDyeywBtTgXvqIVNfMRDT2?=
 =?iso-8859-1?Q?8OKwQ+kvJH5CcoCqiqiDcCxq/iNX8Hg/XE2qtrJI3HprUs9ej9?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CzbHfgdpB2kLOGoJiAjwtgrjgP4aI8iTi1MOw+cLqjC96HRPUkur/XJZaQ?=
 =?iso-8859-1?Q?GWc+9oL6BWYQaE1QiOwo5ik/aFStQwekfQLg8cL+md8H57V6y6gYTe30N/?=
 =?iso-8859-1?Q?PaG+Daeqa546quNZ34HZN/3+mgLxgVe62G2Y7amfn0njLMzU+l6ZSuz+F2?=
 =?iso-8859-1?Q?4KCZKp4FbIQVJplxCjKy+5aLXilCq/87DOqm7wuExJET1E+Zbo0G5s/atZ?=
 =?iso-8859-1?Q?dVxIMwLkjWNKZD1Ys4Okncbb38vvCxJPnO0viHrw4tCpYgi6om3iL3nPAY?=
 =?iso-8859-1?Q?ux/fSEyq/bJ/74B7to3KyDS7YSiJeMNQlyB3ZPyz1LwKp7UChaK/ayo39B?=
 =?iso-8859-1?Q?RQYMy1DEyDJiE9NtI8jbnuT5vinR8ybJtQfaIt7a/fd/lWnK1XUAKs68d2?=
 =?iso-8859-1?Q?DF3u4p4xeKE8S+fgX1N/VsFzr9wnwEmoHR7AhpPs7nqh/kt7vDsv44JbM1?=
 =?iso-8859-1?Q?Klg9TM8wBk4hf98paJYT/dfR+NREir5yKGU4zDV/F8tyxknaezfE8Y8zFA?=
 =?iso-8859-1?Q?huefeNmSaldyPWYeX+oLdVauDXrg1Si/IKh5NNxZWfwVlipDTVmf7ce11C?=
 =?iso-8859-1?Q?IJiQyFgRYScuZ16PYncwFXFlM5KquQ5nawLT4yJZkL/mREbBwYvccIkqwf?=
 =?iso-8859-1?Q?SQEl8SnY4y6jt114+LyNtrfd9nRmYiuYhOfa5Otd5ClTPbshgAA+h2ZjUv?=
 =?iso-8859-1?Q?wx/EyatApSAqSpkjFINZ0r6g7yKnHycJmqzp5NuaOHzLkEjCcO28hI4REJ?=
 =?iso-8859-1?Q?hGFlXF/UvM8O8wBi0EInJkrC/20Xkdvocfwgrl1boXruBoja3fMotUdfA5?=
 =?iso-8859-1?Q?s5YhjlgD5fvVZGo1bdDwESyCtDt6/02kdD33Sup7yGOuWymlO8Fmahrt0l?=
 =?iso-8859-1?Q?Y7hchzs6KwBAZIkw+L6mIFxRAFrvfEXJ+qV7ZeXaU6817cmjBPSHX3+0m7?=
 =?iso-8859-1?Q?m4cpZ9zjRb7/ywD8kLOG/vpQPqKYr/Fnal1KYALQYDgr708xNT0douEFIC?=
 =?iso-8859-1?Q?dmNgiBg2wMCRidDZBLYjN/Xl7CMQLob43VN0IDQEX/wUArtxPJSdix+/B+?=
 =?iso-8859-1?Q?ldX42kfVTXvAiA7BxovxnXPXoZmhl4Cc2mnfKRLUsxBhSxzQYQ+Km11B3+?=
 =?iso-8859-1?Q?7Umt05ooQCx2rT15EfHwZUjqDwOp4cQMajkhgxIYVy6PIw27ZDj22aND15?=
 =?iso-8859-1?Q?I8hnsec5d668ob0uAsnidKKCoZDJ9yxs/zKeQYrghHnLXqTB7MThKnLb1v?=
 =?iso-8859-1?Q?9oN9m9d32oTZ52s6qminZqr1zYyfD3qwBGPkYN2hcq0dseaHXmbPucyGcJ?=
 =?iso-8859-1?Q?ZKvzz2dbTosC1lWrK07tdO2ihog+JEvcIX5QBhgnvOvwm0IVcG1X6KFgE/?=
 =?iso-8859-1?Q?7NwjotEPqcRA5lOvmv6/LQFZwX/5WQOPW+8Di0c/5sVYCtRz/RpLw9Oo1N?=
 =?iso-8859-1?Q?bHgksvyDHVokNH3A?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d8715c9-3fdc-43a8-d2a2-08df5116da6f
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:24:30.5508
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR05MB998314
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002435_282425_799FB072 
X-CRM114-Status: UNSURE (   7.97  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

config_key_release() frees the config_key but not the description=0A=
string allocated by config_key_description_store(), so every removed=0A=
key directory leaks its description.=0A=
=0A=
Free the description when the item is released.=0A=
=0A=
Fixes: 180cf31af7c3 ("crash_dump: make dm crypt keys persist for the kdump =
kernel")=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
 kernel/crash_dump_dm_crypt.c | 1 +=0A=
 1 file changed, 1 insertion(+)=0A=
=0A=
diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c=0A=
index fcfc05edaadc..9f5c2d7c15da 100644=0A=
--- a/kernel/crash_dump_dm_crypt.c=0A=
+++ b/kernel/crash_dump_dm_crypt.c=0A=
@@ -249,6 +249,7 @@ static void config_key_release(struct config_item *item=
)=0A=
 {=0A=
 	struct config_key *config_key =3D to_config_key(item);=0A=
 =0A=
+	kfree(config_key->description);=0A=
 	mutex_destroy(&config_key->lock);=0A=
 	kfree(config_key);=0A=
 	key_count--;=0A=
-- =0A=
2.43.0=0A=
=0A=

