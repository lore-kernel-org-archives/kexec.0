Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E44D606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 08:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=byiO4LwJ;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IoK+UwyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9rv5X/gUc7r6rkLWDaz5yLl6HflbvHHP7eq7r+FMiWA=; b=byiO4LwJlztNkOzEiHbIHxRhVR
	TDl+v2/q6ZTBTwRh7Xatc2xCdVYYXQ5O0mqjlGpFiFq2oJtUUjiCmbW5+BWTHltUtdWQpubXMa/H3
	a2l36VuBhQaMH9TYjTaSHvtcKwh+canINvDWk38f+tc8qBob4NdP7juuolMC98sGLJfj/zXbGv62J
	mSlPyptbcZdnPhrNX+6p1B2AZLEAfycKv1xo8PcbZKie8RG4KzV199gx1SdGi/c7aNFuXRjoie3eO
	gqd9rclfoVfZYm8P7Ob7AQ0c5pmOnQsDbrXKWEOY5MuNwJnhqMDXUHVcsuQmCLgNQpj9vcZ+NIjJz
	yUkmSnGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ27A-0000000Dpl8-2tJd;
	Thu, 03 Dec 2026 08:24:28 +0000
Received: from mail-westusazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d000::] helo=BYAPR05CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ275-0000000DpjO-0bX3
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 08:24:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OqZJXjjj+M/czunQZmsv2QQYigjYM6i86uZra5CnzxKknxGf0kxUwQFFAYTR1Ssx+0wdjQHl4OIt/iJ+Dw7lM95uHJFgmZksgdCmbL3wBguN3FpdcHwkXzEhKryAu/cFI5/IgG5CEqaS3IPGP6ZXmgOTXK8gmI+I5L9jsP+AtIKfPEY0A0n5Q+6wacIXPQHhGWI4+f9u6/Wuj4EyDXanB1+T4bqGaR7iJIJnnOz6OSt3DJSn+s93CtEVs5W5nOfcyErLH24G8znJbpEPbOYW3lH0X84iZ6R8r0ExkoWXl/wrFXHj1Ppfc8e8r1oWp2kqJRHnix1W8fA4x4oz7C1xAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=9rv5X/gUc7r6rkLWDaz5yLl6HflbvHHP7eq7r+FMiWA=;
 b=X1In1A0soJnEm618DBR9Zwese+T9dbRqa60TZVgbJkziUrDLU4Ox0mge7utQF9p1G4ITzXmi+/ZzMBxREgO//rU7pIsJglA/Vv6OsjCBUJY4UrbhpusUhqj93Hicu3fg8V72NrZ4awXl9IQYhSnvblLhWExd/atpvFiq+MLEB5+ZRQkGdYkv9CEBn4Q6tiCXgEJ1Qa/pB+RswvbRvfmIprE8iH07mtP4SQim+rWOzxPBokhxLIhQ7ehCMicOg5g60NIxy7HMDaQ/zIlzbLu43D1CsgWc4qSL8/hSvMo5L8QcI3scX1RRsKLlQFoFKwTMM8JiAuoYbTrrwSp36fB77A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9rv5X/gUc7r6rkLWDaz5yLl6HflbvHHP7eq7r+FMiWA=;
 b=IoK+UwyTNNWhOWLvdHUC4McWfbQJkvYnBvlG5u6p70sntncXhg5GTGUuKE+OgX17SGWcMMMB08e3vND8SGNJDyeLNh9YjRW9ZkpoZwikj68e78q1HAHFN1qmvR5CTyERxpzUsIbD89bMP6HY9LKoXbwhihowP6ShQUPiM5qdh25eRuxySS5d9Qd2NRc90Bv9oAv61rajJTtNoq/OKhMOOk0xxu2C5vZpAUrFbDCMf0gW9cKOSQT9ihyHlXoByHXdcmZUp3cF7Vx8BActpnvTGaxyU+j1JJlZVbpWlGt84MYmKUmw2nRzZqVxbCPuonD20OokqxZVVEDuYm8AAELDrw==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by SA5PR05MB998314.namprd05.prod.outlook.com (2603:10b6:806:476::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:24:15 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 08:24:15 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Andrew Morton <akpm@linux-foundation.org>, Baoquan He
	<baoquan.he@linux.dev>
CC: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin
	<pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, Dave Young
	<ruirui.yang@linux.dev>, Coiby Xu <coiby.xu@gmail.com>, Sourabh Jain
	<sourabhjain@linux.ibm.com>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 0/2] crash_dump: fix dm-crypt key description lifetime
Thread-Topic: [PATCH 0/2] crash_dump: fix dm-crypt key description lifetime
Thread-Index: AQHdgv+unEZBljjaCEuDpQMcy3TKPQ==
Date: Thu, 3 Dec 2026 08:24:15 +0000
Message-ID: <20261203082410.1165407-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|SA5PR05MB998314:EE_
x-ms-office365-filtering-correlation-id: 9041c901-4b4c-4eb5-4a5a-08df5116d141
x-microsoft-antispam: BCL:0;ARA:14566002|25010399006|31061999003|24021099003|8062599012|8022599003|38102599003|19110799012|8060799015|12121999013|15080799012|22091999003|5062599005|24121999003|12091999003|1602099012|10035399007|26121999007|3071699003|102099032|440099028|3412199025|4302099013;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?cpm0khCTmm4Wf3U/CZkNtMDlbjnqBIo5nw4imStA7GDMx4FwtPXhZY1tFe?=
 =?iso-8859-1?Q?qsgfajWnj3UMloErKlYqcqWVuFFnPu72uAk+wOK6jTMKX6TFhTlXO2zX+x?=
 =?iso-8859-1?Q?jMlbT0ovUpWt2C8uz+7rS9iL/FphtGTk90izXEMbUSiPjPrpfkZj5adQZu?=
 =?iso-8859-1?Q?gBpt2qQVzBAKc5e2kzkWzIIpq8BvtGlLotggGxlInNGBzCnXGiGvraOfuv?=
 =?iso-8859-1?Q?/1zKhguHZUucaYkiCTgd+ln+IBwqR4Jy6jFz5VtfLgH2XbLVui4wVzsg5c?=
 =?iso-8859-1?Q?gKvZrYv8UCNqf9aG131iySXRUTAsDn4SydcudBmxWyMawDYPDD0fft7qQB?=
 =?iso-8859-1?Q?rObSNs2BL3wutxlIknIX7i/MuN0h4O2X8erdB1sB5o1TDMxir7BA48u7D2?=
 =?iso-8859-1?Q?Selx9qefC0LVN8SU9YCfyFi5EzgIL7uuSqCt26hj5kaGE7vzTbi9wGBemw?=
 =?iso-8859-1?Q?k2GJLjFDfJw5ggZ5wZthbLM03oF9MmucU31Kp/Zjv+d8uWV2NpEBOjNVMr?=
 =?iso-8859-1?Q?GS1Q57ObK4EKB+IH+to5Tx0Dg8l9d/NLtbJyH6X5XeJl4SgE+ofFBI2h6A?=
 =?iso-8859-1?Q?sqfsHX4a7WibiamymewSpqJJ1gs4ChRxDp6+zFmpH+3i8FNw2myy+Q6e0V?=
 =?iso-8859-1?Q?vL8UaSN7SLvyGDVZNuFsJE6KnFEhc8vXLmDYaZAjfqC/RIwhZDr3prS4Mp?=
 =?iso-8859-1?Q?9T7rGsz1EdUZiJkdOWHObGO0w0Clk75o3TAWHlemfKn6VzsSGZMuXLF4kP?=
 =?iso-8859-1?Q?bDBcgxBcWtKETJ0U07h81tNAIf+X5u8cqaIYZ8dQFRH4KF14sFxRGKo7cf?=
 =?iso-8859-1?Q?f7LCcAC4g49xSN0AGPA62sB/W8kWBdxiLtZZi546ADk7Ji4J3mRbwnF8SN?=
 =?iso-8859-1?Q?melGv3UL5QMcK04DhFNyfShNj8FvlZla04a9AfWMtgVa+LAH7KxQgXQKIc?=
 =?iso-8859-1?Q?jl5EOH05p7mgJ1WG6JZk0IDfCHzMgnE5I7yqqNtCWnR+cm4ZzWgNs2mc+9?=
 =?iso-8859-1?Q?EVMCpEDBg2iENYkdQBLM/Y/NfD3cQklKtn1ArwzbxTOoo9PO6JxD9TTz6R?=
 =?iso-8859-1?Q?Rrl77HCY9ZlX1iSnORZcH7vNyt+qmb17BzereBqldaL5t8kdSZqhNqcaaz?=
 =?iso-8859-1?Q?8NzdvmAxF5bufZZgGel3YhXCQsSO2VnxjFfohrCIcwRXge+79OdP3KMre8?=
 =?iso-8859-1?Q?a6E0jpahXMr0DoD61QvLyVVG2XJKSJq1pt5ON11lRe++B+hvk+4UumGM?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?eZ+L08jDFRaTmeRr+4qyZNzEoMN3BsVpQYezwj0yp31EEKMWRy0klFfC6c?=
 =?iso-8859-1?Q?CH3FrYwZ5HPwon6Xx7UWxm6Pp5G/QnA3G5LCYr2bA0GauwheWRTurNKSHS?=
 =?iso-8859-1?Q?NfBelszTD87V4YPrnWIlCFJ3xQjU8E+ScgzNE9aorhls0cO4Tejv4h77yD?=
 =?iso-8859-1?Q?PG3y4EJGZPvhMHiHzwWUPqDVZG9P07lV90cQZ+rB8KAsRrsQGvdwDKPk2o?=
 =?iso-8859-1?Q?rxjSheMpRCv6ffZdAwyvLux9dLlu9fmrq5SaUFY2UoKLVpsGk5pmhaL/ML?=
 =?iso-8859-1?Q?nVKkGod9s/CLViS+OrUcV+3z6y70gfN1qDmYKX8mNeBHDlHnALs0bSoHb9?=
 =?iso-8859-1?Q?xDGnBzDZoCo52p4UUloXD1QfrYVegBZIfOzFyCRLboPNS3PE9+hcXWYcVs?=
 =?iso-8859-1?Q?hip1fsm3MMvk0XV1IbcIjsDI+w2hu8RNdwA9FKGkBu6oMCPnmddz7zvGCo?=
 =?iso-8859-1?Q?MUB/U6CMhyQQmA3B9dFxioTc8Xjay9wou88bSh1D6VqrXTCwRLKxI8wpyB?=
 =?iso-8859-1?Q?PCR7Y7FsRbObwm/+LrA0HCI/SC5bxWljy7j0WbDpzxCN0vPaY5sc8EDyOC?=
 =?iso-8859-1?Q?2UdLLo7ftQwrlTSKoRr09jVC5kMlbn/+SI4Zm6NRIxfZUYyHo101uvU93u?=
 =?iso-8859-1?Q?cA/ES6v8BmRn0JB+U1mSM0thiYNkVlxuvNIRwet32KGcpHBE4PIy1tR8Tk?=
 =?iso-8859-1?Q?XP0LzugJETkeEQEoD7R9PC9y3H7Y1YFj1E9d7vdzGnyuGs/A++6j3aMpjN?=
 =?iso-8859-1?Q?TKJkAyMg16fr6OtubSevGEhfjjqeAAiMHFNYo6iNUefwL41ffAnGwjZHAP?=
 =?iso-8859-1?Q?SDZ3uWBt1e/kc7pjO1PYNwXnL/fnFLzVarjBa+Y1sRf2iN35EqrRExWKyM?=
 =?iso-8859-1?Q?vs3FAAm19uw/dnna5XfW+ULDY8CYyoLnX53GO3fOV2JJn/Xsvh0z6iRT7s?=
 =?iso-8859-1?Q?f1PiZSTDJfCPxTgL7cwGmiS8gnqbWQHp4tiSgRH3YPIVggbiILHZtMxtzj?=
 =?iso-8859-1?Q?p0lnBjM1bCZB5DaxvPqvdZEtRnCp3cumArjAp1xV1T8jTInYD900ShZqkq?=
 =?iso-8859-1?Q?e+6sTqnWnbY10Rb7WzIw6748stZYCwigywE9GKi+J/4DMEBLWA+jJQ1Ur7?=
 =?iso-8859-1?Q?OBk1RMIgIL75p3UzQqcYJBYgRQeI0xVNk2vP7cdpCbI7thf+x669TOhtgp?=
 =?iso-8859-1?Q?x2x9D0FU+qcoVrBnyEm4sCTl7AI8QmaprEAuMfFS3riXQs0UgtdVvUe36D?=
 =?iso-8859-1?Q?qAbs+oOK9Wp/beB+0gYv1ZbIXcpHf1U+jVRnunNDDuRzRQAhxc+EKb+BDa?=
 =?iso-8859-1?Q?OpuIbOh5qwFYYzWytWNF97q967IXBy9tRAz2y24/zHIoiS3AgMfTi2oy9G?=
 =?iso-8859-1?Q?72+kEg3z+vPsa9qa+RUJATXdr75dKTqy4Xzopty/uhFFJq28hmay8ppPr8?=
 =?iso-8859-1?Q?N/h4GIxv8eUGaogy?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9041c901-4b4c-4eb5-4a5a-08df5116d141
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:24:15.1015
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PR05MB998314
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002423_918719_C9831838 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The description attribute of /sys/kernel/config/crash_dm_crypt_keys/<key>=
=0A=
has no locking of its own, and configfs only serializes attribute I/O per=
=0A=
open file. Patch 1 adds a per-key mutex covering the store, the show and=0A=
the copy made by build_keys_header() during kexec_file_load(). Patch 2=0A=
frees the description when a key directory is removed.=0A=
=0A=
Relation to Coiby's "Bug fixes and enhancements for kdump LUKS support"=0A=
v5 [1]:=0A=
=0A=
- That series does not touch the description attribute. Its patch 3/9=0A=
  holds config_keys_subsys.su_mutex across crash_load_dm_crypt_keys(),=0A=
  but configfs takes su_mutex only for directory operations, not for=0A=
  attribute reads and writes, so these races remain with it applied.=0A=
=0A=
- This series does not fix kexec_file_load() racing with mkdir/rmdir of=0A=
  a key directory. build_keys_header() walks cg_children without=0A=
  su_mutex, so removing a key during the walk is already a=0A=
  use-after-free of the config_key itself. v5 3/9 fixes that: with it,=0A=
  a key that build_keys_header() sees stays linked, so it cannot be=0A=
  released (which frees its lock and description) until su_mutex is=0A=
  dropped. The lock order is then su_mutex -> config_key->lock; the=0A=
  store and show paths never take su_mutex.=0A=
=0A=
The two series apply on top of each other in either order, with the=0A=
same result. This one is based on mainline; kernel/crash_dump_dm_crypt.c=0A=
is the same in mm-nonmm-unstable and linux-next.=0A=
=0A=
Testing (x86_64 QEMU guest, KASAN, PROVE_LOCKING, KMEMLEAK,=0A=
crashkernel=3D256M, booted with oops=3Dpanic panic_on_warn=3D1):=0A=
=0A=
                                       unpatched           patched=0A=
  3 writers + 3 readers, separate fds  double-free         clean, 120 s=0A=
  1 writer + 7 readers                 UAF in show         clean, 120 s=0A=
  1 writer vs. kexec_file_load(crash)  UAF in              clean, 300 s=0A=
                                       build_keys_header=0A=
  create, describe, remove 50 keys     47 kmemleak reports 0 reports=0A=
=0A=
In the kexec_file_load() test no logon key matches the description, so=0A=
each of the 23050 load attempts copied the description and then failed=0A=
with ENOKEY. A functional check (store/read back, 128- and 129-character=0A=
and empty descriptions, count, and loading a crash image with a matching=0A=
logon key using KEXEC_FILE_DEBUG to confirm "Loaded dm crypt keys")=0A=
passes on both kernels.=0A=
=0A=
With the v5 series (1-8/9) applied alone, the first three tests still=0A=
hit the double-free, the UAF in show and the UAF in build_keys_header().=0A=
With both series applied, all four tests are clean, and so is a 120 s=0A=
run that removes and recreates a key directory in a loop (678439 times)=0A=
during kexec_file_load() (4147 load attempts), with no lockdep reports.=0A=
=0A=
The reproducers are available on request.=0A=
=0A=
Not tested: arm64 and powerpc, which call crash_load_dm_crypt_keys() from=
=0A=
their own kexec_file loaders.=0A=
=0A=
[1] https://lore.kernel.org/r/20260909003657.1570544-1-coiby.xu@gmail.com=
=0A=
=0A=
Yingjie Wang (2):=0A=
  crash_dump: serialize access to dm-crypt key descriptions=0A=
  crash_dump: free dm-crypt key description on release=0A=
=0A=
 kernel/crash_dump_dm_crypt.c | 33 +++++++++++++++++++++++++++------=0A=
 1 file changed, 27 insertions(+), 6 deletions(-)=0A=
=0A=
=0A=
base-commit: 5a29cfaf51105039d156dd8a61d2783e8b653667=0A=
-- =0A=
2.43.0=0A=
=0A=

