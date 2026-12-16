Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2058606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 13:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wkazZoml;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gYQaUdFi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PmUTbxJLM1hWYoXMj1PxkSakn7Qbt+kSvfJukgnTkLs=; b=wkazZoml7if3zCRY+QN5oYjZ0Z
	adA91Zeyx+g/wTu8aDzj1v2LwQpZv/0eyw0XwfnLRKqJoUPHDV2d9gvt2dfFyPwC+0jiH5vULceF4
	oCjl08d4tsAyBN4uE2AY5+XMWdhh15iLaTFVNobdYJoqfycL1Bl1nk32z0G+LRrYzfU+V1GzcV0PS
	ypY+Roy1SePYJ30eRM93I51TuwGRQSRnNqthzerMjtyHYMG6FAg5uqcWwd7bE6u3RrBx8tWv8TYIp
	vkZeNrl8ld7mTgav1VSJoVvS/A30koQE63YNKI/zVsRo1EbyNktnG3YFp380i4raNyAMUjh14ai0s
	pzF06SKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp7E-0000000DsiK-191P;
	Wed, 16 Dec 2026 13:32:20 +0000
Received: from mail-westus3azolkn19012037.outbound.protection.outlook.com ([52.103.23.37] helo=PH8PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp7C-0000000Dshq-1Nk4;
	Wed, 16 Dec 2026 13:32:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZfovUS8lNXPGZ1+bor2D+S9M9T0XnY/Q6IEmBnSKQAPlCD8bM6CAsvb+p0P8TZ7jesu/SlHTBpvMx3hESzQp5QiD5s6IqoKIRGM5QOKgD0BrZYMlgGfZUgckNsgla3+VOkUc8oF6HPpMPrG4xdb9MqILGROGu/1uC8w4bS/NlL+rE255ieccvIKors1tvdltHh7KCIEoa04CzcrE78rmLpe8cuVT7xb1QebbhXXdePKC1YjK8jPMWw47Qz4RUJi/JNrh9SWEqifUH8G74oV/C96RGSbcu84pustYrBDFloVv94g32RC1Di1J/DNUzkkkt+unfKeaw2p4gINBKOrNkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PmUTbxJLM1hWYoXMj1PxkSakn7Qbt+kSvfJukgnTkLs=;
 b=XVbNSLcdmKHyxeHysO2asPQCkwHSyA+5buGfAazKXEa/OkMnp3Ft9ehQJeT3zAvaNHNHn+BNtVe1/nQj65RpYWUsBpUtwEKUEyTRzH4n3GlMxSP0eebC69j1Fideqwdjc6H7JOhkdDzEf+qn3B4svpGt0rWtemZqdSGoFxY6pLcyaL3KGHqM5SA5+2OZstx+OUr1NG9wYO/oYQTXJ1Ywn60qJ3m3dt0QGyDHIu0bJG+SGsKiMGVXV8rWfMGhS4SFSw7KHMk/7FJWk0H3yqHuwlDw5NOZRI38Q4ulFQn9hK7tNIiBj5J9FSQd0t8d3a9Fp0ixmS0QMvCTi2JqMqZS6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PmUTbxJLM1hWYoXMj1PxkSakn7Qbt+kSvfJukgnTkLs=;
 b=gYQaUdFiYLZdboH9VRwPNga08QjJf8SK5CeIn8qaao/P9N67t4xcqen8S4RPEjW90O8/q6vpKORCykxUNwDlMTBW+dluOTnrkq6ITyXmEAj0vkO9Rfv5WtAC+kgmuR6xD9rA0AO6Y+aS5/eJA2Bs2yXG9foMePfS+sCmqTPdhjezxgKeNwawrg22k1ypVDk9HUnQXf4zOcRrkPGwrrXX3Wl2HTkn/0mLNH5kSl/s7RLNkxFGsr3KDFvEhrC37Uaw+R8QBF1ANRlH1v4blAdW/TtlqP/+PgrBqtoZV8dRoSTbjXdSSCKhxzSLYcv5ZYNuUUH35y5CPWtEbC3dJRgb0w==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 DS2PR20MB751161.namprd20.prod.outlook.com (2603:10b6:8:404::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 13:32:15 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:32:15 +0000
From: chan luna <NicoleBarnes6102@outlook.com>
To: "pjw@kernel.org" <pjw@kernel.org>, "palmer@dabbelt.com"
	<palmer@dabbelt.com>, "aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"alex@ghiti.fr" <alex@ghiti.fr>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>
CC: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
	"baoquan.he@linux.dev" <baoquan.he@linux.dev>, "rppt@kernel.org"
	<rppt@kernel.org>, "pasha.tatashin@soleen.com" <pasha.tatashin@soleen.com>,
	"pratyush@kernel.org" <pratyush@kernel.org>, "kexec@lists.infradead.org"
	<kexec@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v2 2/2] riscv: kexec_file: use 16-bit accesses for RVC
 relocations
Thread-Topic: [PATCH v2 2/2] riscv: kexec_file: use 16-bit accesses for RVC
 relocations
Thread-Index: AQHdjWA9PO86OwIaAE6OVMUkYILHCA==
Date: Wed, 16 Dec 2026 13:32:15 +0000
Message-ID: <DM5PR20MB21345B2C5D5B8A436E9BAA48D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|DS2PR20MB751161:EE_
x-ms-office365-filtering-correlation-id: c7e3aa2e-5ea3-4921-a296-08df5b78ffb9
x-microsoft-antispam: BCL:0;ARA:14566002|19101099003|8062599012|4140399003|25010399006|20031999006|31061999003|19110799012|8060799015|39105399006|15080799012|15030799006|22091999003|24121999003|24071999003|41105399003|40105399003|260806224601699006|261007181701699018|261005200801699003|11120399003|26121999007|102099032|3412199025|440099028;
x-microsoft-antispam-message-info: =?gb2312?B?ZGVQSDM1K3dEZllzSzFiYnVEL1FIbWRxTFRuQ0tlNU1WRFdibFdkUkVJdTdh?=
 =?gb2312?B?ekJ6YnBWUVZMZjlFUE1qWjhlRERhTGdwNkduczQrR0pqSjZEcjVtWXlmRlFq?=
 =?gb2312?B?WGlYTlc5WHhBVmlpRVdjY2haY0xBVjBheHhHS2lYczljVDNkUVpZRjQ5Y0Ft?=
 =?gb2312?B?Y1BJbTIyVWpCd1RsN3BjeENDUlY5QWp4SVgzZ0FVbW5kOTZKZmVFMHlKOEVh?=
 =?gb2312?B?c1hQalp3eXU1VE1KYldpZHRqN1hsS3kxV3gveTBLd21KdTNmNFZJS1B5S2gx?=
 =?gb2312?B?MkpYaGp1ZXVGaWpJQmRCSXZRSDRrVHVpekxVZjVDVFFGWENyZFpWUnBmZllV?=
 =?gb2312?B?WlhVaHpldmxiRlFVYXlIQ3M2STB5dEU5N2hFb2RlUUdSU2Jjc0xmQU9DckFP?=
 =?gb2312?B?WkhRTS82emVVNHAzdWZjVHg0SVJod2tkSVh3dTF5VjcvNDUyakpTS2NiMytU?=
 =?gb2312?B?QWdJL3Z2VTRYUlRkTXNBUTJVYzVrWFFXWFM2ekZqL2RScjBlVW94RVpBR3Ra?=
 =?gb2312?B?QmhEODZ5RFp2RUQvMkQ5ZVU0aUdxY1h6WHBlN2habThFR0ozK3dQYlBYYUg5?=
 =?gb2312?B?WngwOWtaMDU4L0pnck5pMW0zT3JPL21heXh4R2NrYnRpbUpWaEtRMzZVb1VG?=
 =?gb2312?B?MEZMYVMrcWJaMVE3N0lDQU9wWEdxamxJYi9MbjFkZTVxSmNnM3gzM3ErOURC?=
 =?gb2312?B?QVVTOSs5ZFVNOFFsdlpCK1NBR0VNSHp3YTZveHNJaVloK2RoZDZNa0Z3R0oy?=
 =?gb2312?B?RVZTMGxoQVhZTTFjQlY3Y2ZZdjdBUGp2Z0h2RXg1b3JsbDlSSitEM3NsdWNV?=
 =?gb2312?B?N0hCRFNCSVRDZzJzUG40ajl3VE9FSmhtbHprZ0wwMHYvcTRySHlZcnBNK0hv?=
 =?gb2312?B?VTJHRnpLNEVjVDRsSWVVK2JQY0F3bStUSiszMWoxQzFjUURRcUpCaVVxSHRC?=
 =?gb2312?B?SHpJMkFvbGZmSm02dVhzSUVNMElGSlA0S2hGcTJNYlZjYkdicVAvTVlZYXFU?=
 =?gb2312?B?VTdtelpSUU91WkhDZVJ0azVVL3BLQ1dDbVhLUk1KYTd4YkV6UkExU2daVFNT?=
 =?gb2312?B?UCs3eFdMK1NwNCt4ZmtEMFUrK0I5RzVOdHQ5eXNNNW8zV1Q0Z2plZU5MbDRo?=
 =?gb2312?B?alhnaDJpaUNQVEZnaE4vRjRCUTZSVGRJTkwrQ2dpVWtwbU9nQjQyQk1yUlUx?=
 =?gb2312?B?N1QrU1I5b3RXeHViRENZaEdlQ2lEWG1VTExVbmZacHJwQjJ1c3kra25jb2M3?=
 =?gb2312?B?bHhLTnY5RVZRSzBHYmcyUmhCdVgrZkxqWitWOFZZUnJRdnJEeWVGZ0RCQ1B4?=
 =?gb2312?B?NFlzZ3VEdlJSWndLTWlnaFMvRUhsaUFiaTdVTGg3Nk42bEIyNmhUdFFpRm9D?=
 =?gb2312?B?d2x0aDNYMUtmb3hWRVFVc0IrVjJwNWY1c3V4MmR3MDc3OW5wZVNWaS9qT3BE?=
 =?gb2312?B?WXIrbjUzWW1USnJMSzUvVCtIMUxuUTdWMkwyNHN1VnRpNGhJU2FIS0NxenlS?=
 =?gb2312?B?TGtJeFhEczhiUVY1aU9iRHVibUlzbjVpdGVDOFdicGRDaFB0VFRUK3oyUEZa?=
 =?gb2312?B?RjJQQytQV05oc09aMTBDUUJYd01qc05Rb2NCb2RlVUpTUWlOYkNvTE1Ib1lx?=
 =?gb2312?B?ZlRwanlQN0pmT0MwMUFzSExRalZVT0lEZlhRanVWQytXM0NDMzMzSXVJcEtR?=
 =?gb2312?Q?3+pctBs4pkgAQ8K3TUrn?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?TjRST0pWT3QxSmV4UzdxckJaV094K1lBZTdKSndhQ2lVYkU4N3hwL3c4NzNB?=
 =?gb2312?B?T1lqUnRkYVFHRE82U29ub3plNTFOOGpMVHNDQXdoNmUraUJVbU9rMlBGNW1o?=
 =?gb2312?B?WUpyRnFHVWdZUTY4M3p1SFFhMlF5ODBkQVR5bkJ2VnFCdk85aG1qVk14MW5J?=
 =?gb2312?B?elFDU2IrcjcxU3c0bVg2WnJPQUJxQXVqaEVmVkdaeGs2Wk0vLzVDWURMU1Jr?=
 =?gb2312?B?YlBOOEE0eXpUZ0ZsemtKZm5IOXRJeVdZTXBHdXJGZWdoZ3hNVEZLZDFiRnVP?=
 =?gb2312?B?THlXNEtoLzRLYlU3KzRzSWlBdUZEZHVsRGRvcmZwVkExZ3QzdnhiZDh2cW1J?=
 =?gb2312?B?b3l2ekFxM1VWdElTUmhGd2RMSG5nYjcvNVZRSm5NK3lENTJydGtHZ1ZiOG5x?=
 =?gb2312?B?V3RlUk5lRjNpSzBTQk5Ya2xPdVRNSVJhYkY1eVZIUklDR0ViNnRPbVBmempi?=
 =?gb2312?B?OGlVREZrNjdVMXBJL2N6QmVDSGZhU0VXSzVaS2k0cEwvRkZ1Z05lSGEreXZD?=
 =?gb2312?B?aGZmNHNxeVREem5KQ2QyZXA5M2J0RG81ZUlhYU4xY3lMTFlMOWFkSUZFZTl2?=
 =?gb2312?B?T2w1MXBpeDFSamZOd3NrQWIyYXdGMTJTTTVuaWJra2xjSjBNMmZzMmlnb3g4?=
 =?gb2312?B?TzNrVGx6K0QxL2YwUi9VNHhkbzZQbHY2SkQ4SEhoR3VoY3piN01sR1BEb0F6?=
 =?gb2312?B?MUtydU5YallTUkZzRko3bUl3YzNiZzV0dldqYXYzL0MvWkR3cEpKQWxTUC9M?=
 =?gb2312?B?RU5ZUkxDWi83QjV2MzEzMlJvR1kwOURQbzl1RGlNVGNIcjg0cFZVUUM1MWVa?=
 =?gb2312?B?RjZEQVI5ZmpSeVE0aDBuL3IxU01rZU5IWmZ6alZ0WWoyM0FNUC95eGZ4MUdq?=
 =?gb2312?B?VkR2NjJzbTBNRWlqMDNOZXNRWW12OEpsQVFUUGIyWnhvWlZXWk5LMWFDT0xx?=
 =?gb2312?B?aTh2ck5CZjBiM0tNcnlxd0RUZFgxNVpEZ21xc1hWYW5YUFd3alJBS3FMR3dt?=
 =?gb2312?B?VWIzejZUTjZoa0xEZHNYNFU1Ymp3N2hZNlZ6VUN6MjJ6RGxyVUd1czlkbW1C?=
 =?gb2312?B?OGEvM3Z0MjNSQzkvUGVneWRWSkZFYi9RTzR1U1FidjhYSGI0YTRIak9uQmFx?=
 =?gb2312?B?VkkrMmF4Z0J0cU1qZzFxcHRVaDV6WTIva1ZnUDJyTVpxTWk1OTlCS3pXaUEr?=
 =?gb2312?B?ZFFaUFltb1RNWmZRMUYwN3dlRGVqdlNwbEdvUEgxWWZQeDFZcEoxWVdsMXor?=
 =?gb2312?B?emFlYXY1UU1wcnFCNWowS1VoM0RjazBROEM5SlNKOGlXdzNuTEp5cXkyVVBB?=
 =?gb2312?B?clNUY29BNXAwQXNXMkM0R1VQR05jQlIveFFJeGZ0cVJOdjlPdGtDZDhSUUs4?=
 =?gb2312?B?SDhFT2lNcXU2U2dwcWgwOHBLdCtONUFsZlRTQ3BMaVVmUEpnZzBadmdFQVE0?=
 =?gb2312?B?Q0tmcmY4bDl6S3pOOUF5ZlExNmpqN2NYQU5ETzBHSlRaYXd5QWlzVS9jNHpo?=
 =?gb2312?B?czU1MnFnbVNpY2dlRkMxMGx1K1Zwcm1uUzVRMXNMYXBPOW9XRlhwY3ZZYWsr?=
 =?gb2312?B?bmU5OHNUZnBZSWxJQmlQZ2NCbkNTWkd6ZWt0dUZ1WFBURnFQSno5b3JjZ2JS?=
 =?gb2312?B?UFBWZ0ljNms1RDBFc2dOcVYrYmIrYWdmU2VXVGlsc2RscGtJeHFSdzRFc2Nm?=
 =?gb2312?B?V3ZqMUVtcmxQR2puRGJrSVJiRjRCUFpaTTFpMFU1TnlyTmRyQW4yeUhuQjFn?=
 =?gb2312?B?cmZFeHNvTG14ZHF6T1NYcWlYMmx0OU5aZ3RSK2NmNjMraExQb0hmK1pEY3Rq?=
 =?gb2312?B?ejVHSk1HUDJ6Nnl3NmhVOEcxNnY4dGJsYWVOM2F5cElMR0pWTUplT1RVV1lH?=
 =?gb2312?Q?aRUu5nghLdII6?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: c7e3aa2e-5ea3-4921-a296-08df5b78ffb9
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:32:15.3920
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR20MB751161
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053218_377339_1DBBB0E5 
X-CRM114-Status: UNSURE (   9.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogbHVuYSBjaGFuIDxuaWNvbGViYXJuZXM2MTAyQG91dGxvb2suY29tPgoKUl9SSVNDVl9S
VkNfQlJBTkNIIGFuZCBSX1JJU0NWX1JWQ19KVU1QIHBhdGNoIGEgMTYtYml0IGluc3RydWN0aW9u
LApidXQgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQoKSByZWFkcyBhbmQgd3JpdGVz
IDMyIGJpdHMgYXQKbG9jLiBJZiBzdWNoIGFuIGluc3RydWN0aW9uIGVuZHMgcHVyZ2F0b3J5X2J1
ZiwgdGhlIGFjY2VzcyBydW5zIDIKYnl0ZXMgcGFzdCB0aGUgYnVmZmVyLiBUaGUgaW4tdHJlZSBw
dXJnYXRvcnkgZG9lcyBub3QgcGxhY2Ugb25lIHRoZXJlLgoKVXNlIDE2LWJpdCBhY2Nlc3Nlcywg
YXMgUl9SSVNDVl9BREQxNiBhbmQgUl9SSVNDVl9TVUIxNiBhbHJlYWR5IGRvLgoKRml4ZXM6IDgz
OGIzZTI4NDg4ZiAoIlJJU0MtVjogTG9hZCBwdXJnYXRvcnkgaW4ga2V4ZWNfZmlsZSIpClNpZ25l
ZC1vZmYtYnk6IGx1bmEgY2hhbiA8bmljb2xlYmFybmVzNjEwMkBvdXRsb29rLmNvbT4KLS0tCkNo
YW5nZXMgaW4gdjI6Ci0gQWRkIEZpeGVzIHRhZy4KLSBNYXRjaCBhdXRob3IgYW5kIFNpZ25lZC1v
ZmYtYnkgbmFtZSBhbmQgbW92ZSB0ZXN0IG5vdGUgYmVsb3cgIi0tLSIuCgpUZXN0ZWQgaW4gUUVN
VSB2aXJ0IHdpdGggS0FTQU4sIGtleGVjX2ZpbGVfbG9hZCgpLCBhbmQgYSB0ZW1wb3JhcnkKS1Vu
aXQgdGVzdCBvbiAyLWJ5dGUgYW5kIDQtYnl0ZSBzeW50aGV0aWMgYnVmZmVycyB3aXRoIGFkamFj
ZW50IGNhbmFyeQpieXRlcy4KCiBhcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUu
YyB8IDQgKystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9hcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYyBi
L2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jCmluZGV4IGVkZTE5Y2Q3MWMu
LjAyYmViMjFlYWUgMTAwNjQ0Ci0tLSBhL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNf
ZmlsZS5jCisrKyBiL2FyY2gvcmlzY3Yva2VybmVsL21hY2hpbmVfa2V4ZWNfZmlsZS5jCkBAIC0y
MDMsMTEgKzIwMywxMSBAQCBpbnQgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQoc3Ry
dWN0IHB1cmdhdG9yeV9pbmZvICpwaSwKIAkJCQkgRU5DT0RFX1VKVFlQRV9JTU0odmFsIC0gYWRk
cik7CiAJCQlicmVhazsKIAkJY2FzZSBSX1JJU0NWX1JWQ19CUkFOQ0g6Ci0JCQkqKHUzMiAqKWxv
YyA9IENMRUFOX0lNTShDQlRZUEUsICoodTMyICopbG9jKSB8CisJCQkqKHUxNiAqKWxvYyA9IENM
RUFOX0lNTShDQlRZUEUsICoodTE2ICopbG9jKSB8CiAJCQkJIEVOQ09ERV9DQlRZUEVfSU1NKHZh
bCAtIGFkZHIpOwogCQkJYnJlYWs7CiAJCWNhc2UgUl9SSVNDVl9SVkNfSlVNUDoKLQkJCSoodTMy
ICopbG9jID0gQ0xFQU5fSU1NKENKVFlQRSwgKih1MzIgKilsb2MpIHwKKwkJCSoodTE2ICopbG9j
ID0gQ0xFQU5fSU1NKENKVFlQRSwgKih1MTYgKilsb2MpIHwKIAkJCQkgRU5DT0RFX0NKVFlQRV9J
TU0odmFsIC0gYWRkcik7CiAJCQlicmVhazsKIAkJY2FzZSBSX1JJU0NWX0FERDE2Ogo=

