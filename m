Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99625606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=COaPiBqt;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=JogHexVh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z+cyHq0aPunIGvKsLcwt99hy5mxNGIZl+Z/zJmwE6Ic=; b=COaPiBqtqlvlgkpN/Ds4Rvwz+x
	qEMGcNHjDkRlK6qt/qWOI3ETBrrEpXWM9DAHwODhFp2bRRyexincv2vNW3uKni0UUyMnYXuQKdg67
	2PVX6b4tG+ljv+7HGaIaW9ZXPQgzSew0OJuK7kL2TWbMfQTthtQmNLj/xwUCVO+exwhX0C7i0FQ8o
	fzw704Uup8P/+DDQ4wWBQI/ovlHX1gUMFt9PfxX/IvgYC2B82WuAN1xwAxEuEYThkDdDWG5x6gBZo
	RDIh9uIWHVuUgstLedLM1ykw5Q60uNNL1lxJzdZlBzyyz1rUIfA6Q68KvyH1esXxCVj3l4JGUDbmD
	3K/IM8zA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgwp-0000000Fwms-1PJp;
	Thu, 10 Dec 2026 16:24:47 +0000
Received: from mail-southcentralusazolkn19013046.outbound.protection.outlook.com ([52.103.14.46] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgwm-0000000Fwlr-2Epd;
	Thu, 10 Dec 2026 16:24:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ak0g+yiNtlfsn1DQn3IJl7iMSe9volR7cW2b7gUVfdrNtydr5xOIZaKKK+DaNSp7WKoxgGgwpmUJvEM59ZBnd4VUP5GPPKRKbf7WwTK9fD2P/yok/vMNEBVS6tJFywO9N84CiBWE08T0IV+Iit5HQpXTkhz7qAKEEipzIpaH2udcXRM9yRy/8vdQet7ES5S9wXICTvXQHpjFcZeKG97HRymwLYEpqoaYgydFBwb75BFBKjuNfPt4WIbAZDAEgSrsndEzbv15ZZQoYTRapsjtj7db8bdsGvLp7nQ42gFTLIOpkrQf6NA3uGiuRxVPMwf8Sch7NgsMc+KsM47odxnU+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+cyHq0aPunIGvKsLcwt99hy5mxNGIZl+Z/zJmwE6Ic=;
 b=DOMsCLJUsglSer0C9+EIQOzBnZiJ3Scbchc4WmOQap6OfJ5HHlXBwbKgkmU1ZYEqVnTb/V4gegInR+zn3HN10z9QN7EOYfIYmm84NfmWfATdE9Sd1SD34C47sL+TSIpb/Z396VZATJiPzQ1tNSxhYmk/TLf00izgHwQ9JyQ+IebbtMnQZ5s4WqogzBGe8/jBlwG/4QQpwkcrYv3M82dtlY+Sd6rdv402JPUEqpDgl29QAaqFfY/7fdzftsmOz+5Ox5qsAGte4yeh6gkDbx+obZ1OEJ/rZ9eu4r+FiPU4rcXwH9+zy087wJ9e/goZ74T97UJf8Ln4iqeABDdyxZfv4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+cyHq0aPunIGvKsLcwt99hy5mxNGIZl+Z/zJmwE6Ic=;
 b=JogHexVhn3eZDF7jEJHNtuAu7JrfmAECf2RBCBHb9sdATAYtQAQNZZG1MTFc3mX6k3LVi35KOKut0MsPCBLnWQ4n3pfMM+E58V+aFJqyXiMItZvp7PC9eEHtF3d5PWZ1UjnYK+dpDG2khITkjG72WBjAME5etaezbNAQerzhZeV9J0Oc9wvxQz4hytxi76R6gbWpGYe6hugpUKcMZ+on94asojoxHt5fXBd7GqT+MYJa3QkWPIWc0lzasJ+oiRR+gUSgsWb8ey0ZqeWR2yL2hrqhDYKxUEUeBMbUr2GUoRpCnmLc7fyZN7VzbCeLdG9BJntewNUKz2dor7U6l3ih3Q==
Received: from DM5PR20MB2134.namprd20.prod.outlook.com (2603:10b6:4:b1::39) by
 DS7PR20MB6284.namprd20.prod.outlook.com (2603:10b6:8:e2::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 16:24:40 +0000
Received: from DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f]) by DM5PR20MB2134.namprd20.prod.outlook.com
 ([fe80::e2cb:726e:b28:262f%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 16:24:40 +0000
From: lite luna <NicoleBarnes6102@outlook.com>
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
Subject: [PATCH 1/2] riscv: kexec_file: validate section index before reading
 section name
Thread-Topic: [PATCH 1/2] riscv: kexec_file: validate section index before
 reading section name
Thread-Index: AQHdiL/cZdnvp5azCESfmRPTYX7ziQ==
Date: Thu, 10 Dec 2026 16:24:40 +0000
Message-ID: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR20MB2134:EE_|DS7PR20MB6284:EE_
x-ms-office365-filtering-correlation-id: 015a693d-ee7b-48df-bec6-08df56da173c
x-ms-exchange-slblob-mailprops: 5fu/r660v9Mj6U6kz+12O9pZy2TuKGHDnDANQd1RhHFOOzpfkE9ubbeHHKK5YGHxdEHbOwbn2dHkDCfYSqwtsLqeiv7qUUSXnMU5B/jXeJWSVSrX8eZiuomux5SUw4wiRIb/nWuIq9jxgp4KfIN4X+mgOEoI1nTI4ocPecajwH2twVeq4ooy/P1pjkSInlkdVvwG6YAZkvRLP1+FZsVwgpDWKdIEmeRf5FACV4GWMxB3pp6eKuAcY6taZY75XvjZ296BHcHN6FyhuW5fFpO/xTWjLkT7xja1PdMyYyJncnSLA3QU9k12x1PsXymtgxc3aSw9pubwHRlMjirVvN9Sd83Bsy9QPUjALk8NMnPOp00gwarleoXHTbn11SkbD38co/GmMqZxeD75LppHMy2ulkozwN5SmauWr2++YlsL31nY6ilF3CHF6BnTdNrFegfTVVM7muyv5G3bfEI2C4FKUgIIyZdF5DRa9Mg3sdYeoj01H6ypOSDoyp+UgPiorLMnoZNMPVkKr1T16nUbIMjCS4GZqpUDhzNsjRJk6Z2783V6M1GU9JKhRc0RRPInltRIx2kl0+4wPNcviZ6O4Bq3Oe4sOLhFHNRtuE+VFB7z+4gXFXGX+d7v9kUN+vzpMJXqXmgUP40qqKEH2Rmo1EU5C7nG6j6RC/nrEwVZwWT4GJQFmDx2OHw9eCpxEQiiExNDoKIUZYrjRKCZs/Q43lj954TZm0D1xjLANrLe1WF7p9U=
x-microsoft-antispam: BCL:0;ARA:14566002|19110799012|24121999003|41001999006|22091999003|8062599012|8060799015|4140399003|19101099003|6140399003|39105399006|15080799012|31061999003|15030799006|41105399003|40105399003|260806224601699006|18071099003|26121999007|3430499035|440099028|102099032|3412199025;
x-microsoft-antispam-message-info: =?gb2312?B?U0tYbUNBU1FHNDBTc0VlczJDV3NxK1ZIa2NneWZweFF1ZmlKUzkxandVZTlj?=
 =?gb2312?B?eXhrQkoyd2daSkJ0bjBCaU5RZHNDL25kVWd5SFVNMFcwOFBFY0lFVm00OEV5?=
 =?gb2312?B?RFlweDhrT3lYbmp0SCtRT2xidW9SenJvWVRibjZKQm15TDB2dzU4N1VtQ3RR?=
 =?gb2312?B?cUN5OE5mY3B3K2o2cURmeEhXT3pWTVpCejk0TlpNU0RETy95WFd3V25XSnFl?=
 =?gb2312?B?UmM2eS96VUpDTUFkbTBkQkxpQUlhUjNiVmh0N0o3S3FPd3VlOGQyb0FVOEl0?=
 =?gb2312?B?WVVGN2gzOTZaQ2p1Z3p5SFpMTldMZkREdGFyZWJ3UkUycW92a1dCUGgrc2xs?=
 =?gb2312?B?WmR4ZnBldGgwVXNaR2J3YVo3YUZXRmphbTBZTlc1djFhS0hRUHJCcEw1Z3Y0?=
 =?gb2312?B?VDV1WTJnNUw0OWZFZlpyTWp1d2FZcEtCWGVZUjRvczhOZTlBVG45TEsxeEg3?=
 =?gb2312?B?RXhvVkpnUmxwUVZMMDU4T21OS3F6Z3FTYS96K1VBaDFrUFZTMEt6ajJDTmlK?=
 =?gb2312?B?cE9vaFBrMXo1aklHa2VORHByanQwT1ZBa3lHUmMvTFh1N2QrajBEVnpndTMz?=
 =?gb2312?B?dXFQK1dudERMald6SitWSHd6WkhFTytEd1JmcS9KTDlVREkzSm80b1hJQU5P?=
 =?gb2312?B?QVhOZ0JhRGthM1FQK2NPR1JCczA4UjdqWFdFWDZSVmIxZ1pKQkJEV2R0UVJZ?=
 =?gb2312?B?VjhqUy9NQ08wK2hnTFlzY2h3MldZY21lazhVdWZZWmY1UXFUVGs2RXlGRWo0?=
 =?gb2312?B?dlU2dXdZT2xGdnE3SE90V0FXdWhLMTFaTTdYb1RaKzVYU3hsVkFqai9iVnJ4?=
 =?gb2312?B?L2ViRDFPN1BtUjZLMmVmZ2RJdE1UaElxVWp0UHJCNjBzOUFoZmFWdDBLNnJI?=
 =?gb2312?B?Q1NqNE51dW5XR0ZWM2dvZ2NHaDlXUytDT2lIOExReWV0SVJHQ1E0QjZ4OHJB?=
 =?gb2312?B?a0NXaTdZVHdqclFRN0hYSXpITU1UeXp1R2VtU2pJK1lDL3dyaFA3Wjl4Q0RV?=
 =?gb2312?B?eUxDWFJzQ3RRZFp0YlhrQ3A5Y1ZDNWN5bnRBZ3RTVDgxOHNMYVlBWWY4NE05?=
 =?gb2312?B?SWRFOTQvYVFxbGdpN3VJT0huVGxsWm5rWkVNaGJSVFg1Q2RQNld4ekt4cE95?=
 =?gb2312?B?bnlYcjY0YmpMZEpsM3BZaVVmNHkrRUZDaXR2WXN2Y2hoVjBRYnVaVVZrdjRz?=
 =?gb2312?B?ZUdjbFRvMG5qUWsyTWZkUmlQZWtiY0h6TjU0d0Zoc0lmb09oR2Q4ckNoRkhH?=
 =?gb2312?B?K21lNzJ6RU02OEdNN3ZUYmFyK0NHVVhKVW5uRU1DcnRZbTE0ejhIcVcweWxN?=
 =?gb2312?B?YjFybkRnaW9XTDd0NENVanV2K2hQc2FCRGhXY0RiSjNwV2lXSnlnTnFuUEVO?=
 =?gb2312?B?bmxiamJubEYzcldacXBGeFMyN3BQYlBucHcxRlo2dTBjY0NjN2tqOWpNL0Ft?=
 =?gb2312?B?TzRyQ2tGK3lVTHFSSHM4VkVERVpyN2RtalRtUHdaODJ1NGNUTWFhZ292L2NU?=
 =?gb2312?B?NmoyeE02SzlhL08rZnJhaGszZW9KR0RFVkRHeEtobS9MWlJ2ais1WWxhV2tP?=
 =?gb2312?B?Rm9tOHlnWVlWS2NZL1N0UUpSbzZZcklMRHhreGc0VzVqbGtBRVdidWNDd2s0?=
 =?gb2312?B?d0pUeSt2aXcreVFrcUlMamwvZTI2SlE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?gb2312?B?VDBHV0lZcmlnM28yYjZ6SU1zRjlwaFhwZW1YbWN0eWxWRDNkanVUdFJGcGNp?=
 =?gb2312?B?aTg1MnJDUWM1b3k3d0Rkd1YyNG9ic0dNcGtZeUlNVm81dVE2VlpCT2Y0UmNv?=
 =?gb2312?B?bHljY0NNdWx6ai9pUGtzRXp0U0JXcXJ0TkJ3THEzeTBmWUZEZHc1MVpkLzNu?=
 =?gb2312?B?cmxib0YwZ0JqOVgxVXpWZHJqelRCOUJVbkp3SmZoeE96WmlONzJBdkQraWJm?=
 =?gb2312?B?Z3J4VlMxQkJHUzRXRUpQaGVXSWVTcFFPLzA0cHJjc3VuQkt5V2t1QzFlL1ZH?=
 =?gb2312?B?SjRLbUdnR2lFV2JDcG1xYmNSak9OM1lkTmhKVmp4NmxGYlFkUjlITmo3YTVY?=
 =?gb2312?B?NXRuTTNtVllad2VRYkhYUXI4dUVnS1FGK0ZGWEczRDU3dE1kREg3MWtqeVhL?=
 =?gb2312?B?Zmx0aS8rMXB3bkloMlU5NStma0U1UVFkVlV5K0dtdVAwL0ZRbTE5RGxlN2dj?=
 =?gb2312?B?OTQzL3I1MlZjSGlJSEZudWZwNVJjQWdRaWpScWJoZDV5NEFEa3pzNW1QZzlm?=
 =?gb2312?B?NENWYUk0NTFwS3Zod0JjRFNNaHJUdnI4WDc5NGQ5ZnRwME1tajdqSmpBQVB2?=
 =?gb2312?B?eC8vT1gxbWhoaDUyRnArRWF3ejNmcWwzR2lTTTF5aTBxVS9XT0NMVnhYMU9F?=
 =?gb2312?B?NGtOMzBieS9IY2VENTd4ek1ZQTUxTGJrMUNCTFdSNkJiV1gyTmpSejJ4UFZN?=
 =?gb2312?B?QXRHV0VqVHEySTNkN2dxWS9LWTQ4S20xcHRlUWJNdVpkYkJqRUR0cVhxVEFJ?=
 =?gb2312?B?bldEM0s0WFFpRWtXK01WdDEydVBUMy9PMHd2akdacFMyanlKWWpQTUYwL1Zt?=
 =?gb2312?B?U2x3dVdGZ2p3NmovTW1KTk53K0pnZEpLZVpCY2xBZzdGRGhvVHRwU0w5eVEy?=
 =?gb2312?B?Vlh3NUZ3VVgvT3Z3SE1LVnFjdkNEbFZKb3FFOHhRR2g5Wms1aVdjVnpTdEhr?=
 =?gb2312?B?aFhxOVpTNzFRMzFETGhmd2EzZnZaaTMwY1FXRFZqTm10bW1MenFpSVd3eDd4?=
 =?gb2312?B?Q3hqYzZaMElTMlVSMDE0akpOWEhadjNUdXRVYVAwby9jdUFnekxGNDJpeVo2?=
 =?gb2312?B?QnpycFBRRHlRdWMxK0NJZmZQSDJCUkVENmlCMFhicjZJdVV6OGpSVjE2bTdZ?=
 =?gb2312?B?WUNlWU5ncVV0RDRTeDdjY2FZakhYSmVUc2dqWEN3ejg2cmFJRGxzWDBjNUV3?=
 =?gb2312?B?bW9yMlpWVTNMVEVtd3IwSEx0WW1zYStsYzNSMFFnSi9zUjE3eENIRG9KSHJO?=
 =?gb2312?B?aDlNdkthK0VhN0J6NGRlNlA1WGtQRUFRU01QRUsxVm82M2tPS2gvdTJMbHJ6?=
 =?gb2312?B?QmZXNGVWMkk4cnVjem4vdVRTamN4cFlHemdtOVZrYVVxdXcwbytKQm90Kyt2?=
 =?gb2312?B?M015OVdzMmVEcW1vaWcwVzlKT0U0WWJrdncwNm1oSzFZQmJHUE1pZmt4L0Ew?=
 =?gb2312?B?RWtvSGVoWHppOWlmWmduOTJ5cDJrbTc1cEptbEJxVUIvb1ZkQkZ1dmhsbnJu?=
 =?gb2312?B?RkpuT2I3QW1HR1MxNGxPOXNXN3VEQWtFL3lRMFdhQmkwVm5BSlh3Y3hXQ2hw?=
 =?gb2312?B?TjRIL2VlTmZwQmhNb2tkeFBuaTRQQlkrZ3BZa2RRQ2pHVUY2VmJmSW80aWpT?=
 =?gb2312?B?YVdJM1BHVFdKUC8xNnQ3KzYwV1RLWjVET3FJNXdiMnVzemNQREc2d3VZU1hK?=
 =?gb2312?B?TkFnbGNla2tOekJiQ1BHbTVjcWpZQ0c1Nk5oMWlKUi9kT1ZtVkQ5RDV3R1ds?=
 =?gb2312?B?WlNna09iU0Q4d2VKWktRbU1hWVlVVElHbUJMTkpDTkxrZm9mMi9RN1N0MFNO?=
 =?gb2312?B?VzhwVzNZaTgyblcwMFZ3d3RoUlUzNTlSTzNuUDFYWlQzZi9sNEN3UnA2eDhm?=
 =?gb2312?Q?ZWwDXhRPJLhsr?=
Content-Type: text/plain; charset="gb2312"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR20MB2134.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 015a693d-ee7b-48df-bec6-08df56da173c
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 16:24:40.1999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB6284
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_082444_576412_96E07C00 
X-CRM114-Status: GOOD (  11.65  )
X-Spam-Score: -1.9 (-)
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

V2hlbiBzeW0tPnN0X25hbWUgaXMgMCwgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQo
KSByZWFkcwpzZWNoZHJzW3N5bS0+c3Rfc2huZHhdLnNoX25hbWUgYmVmb3JlIGNoZWNraW5nIHN0
X3NobmR4LiAgRm9yIFNITl9BQlMKb3IgYW4gaW5kZXggPj0gZV9zaG51bSB0aGlzIHJlYWRzIHBh
c3QgdGhlIHNlY3Rpb24gaGVhZGVyIHRhYmxlLiAgVGhlCmluLXRyZWUgcHVyZ2F0b3J5IGhhcyBu
byBzdWNoIHN5bWJvbCwgc28gb25seSBhIG1hbGZvcm1lZCBwdXJnYXRvcnkKdHJpZ2dlcnMgaXQu
CgpNb3ZlIHN5bWJvbCBuYW1lIGxvb2t1cCBpbnRvIHRoZSBvdXQtb2YtcmFuZ2UgZXJyb3IgYnJh
bmNoIGFmdGVyCmhhbmRsaW5nIFNITl9BQlMgYW5kIGNoZWNraW5nIHN5bS0+c3Rfc2huZHggPj0g
cGktPmVoZHItPmVfc2hudW0uClVzZSBzdHJ0YWIgKyBzeW0tPnN0X25hbWUgd2hlbiBub24temVy
byBhbmQgIjx1bm5hbWVkPiIgb3RoZXJ3aXNlLCBhbmQKcmVtb3ZlIHRoZSB1bnVzZWQgc2hzdHJ0
YWIgbG9va3VwLgoKVmVyaWZpZWQgdW5kZXIgUUVNVSB2aXJ0IHdpdGggS0FTQU4gYW5kIGEgdGVt
cG9yYXJ5IEtVbml0IHRlc3QgY292ZXJpbmcKdW5uYW1lZCBTSE5fQUJTIHJlbG9jYXRpb25zIGFu
ZCBvdXQtb2YtcmFuZ2Ugc2VjdGlvbiBpbmRpY2VzLgoKQXNzaXN0ZWQgYnkgQW50aWdyYXZpdHkg
YW5kIEdlbWluaSBmb3Igcm9vdC1jYXVzZSBhbmFseXNpcywgcGF0Y2gKZHJhZnRpbmcsIGFuZCBR
RU1VIEtBU0FOIHRlc3RpbmcuCgpTaWduZWQtb2ZmLWJ5OiBsdW5hIGxpdGUgPG5pY29sZWJhcm5l
czYxMDJAb3V0bG9vay5jb20+Ci0tLQogYXJjaC9yaXNjdi9rZXJuZWwvbWFjaGluZV9rZXhlY19m
aWxlLmMgfCAyMiArKysrKysrKysrKy0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5z
ZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvYXJjaC9yaXNjdi9rZXJu
ZWwvbWFjaGluZV9rZXhlY19maWxlLmMgYi9hcmNoL3Jpc2N2L2tlcm5lbC9tYWNoaW5lX2tleGVj
X2ZpbGUuYwppbmRleCAyNmNkMmE4YmQwLi5lZGUxOWNkNzFjIDEwMDY0NAotLS0gYS9hcmNoL3Jp
c2N2L2tlcm5lbC9tYWNoaW5lX2tleGVjX2ZpbGUuYworKysgYi9hcmNoL3Jpc2N2L2tlcm5lbC9t
YWNoaW5lX2tleGVjX2ZpbGUuYwpAQCAtMTMzLDE1ICsxMzMsMTQgQEAgaW50IGFyY2hfa2V4ZWNf
YXBwbHlfcmVsb2NhdGlvbnNfYWRkKHN0cnVjdCBwdXJnYXRvcnlfaW5mbyAqcGksCiAJCQkJICAg
ICBjb25zdCBFbGZfU2hkciAqcmVsc2VjLAogCQkJCSAgICAgY29uc3QgRWxmX1NoZHIgKnN5bXRh
YikKIHsKLQljb25zdCBjaGFyICpzdHJ0YWIsICpuYW1lLCAqc2hzdHJ0YWI7CisJY29uc3QgY2hh
ciAqc3RydGFiOwogCWNvbnN0IEVsZl9TaGRyICpzZWNoZHJzOwogCUVsZjY0X1JlbGEgKnJlbGFz
OwogCWludCBpLCByX3R5cGU7CiAKLQkvKiBTdHJpbmcgJiBzZWN0aW9uIGhlYWRlciBzdHJpbmcg
dGFibGUgKi8KKwkvKiBTdHJpbmcgdGFibGUgKi8KIAlzZWNoZHJzID0gKHZvaWQgKilwaS0+ZWhk
ciArIHBpLT5laGRyLT5lX3Nob2ZmOwogCXN0cnRhYiA9IChjaGFyICopcGktPmVoZHIgKyBzZWNo
ZHJzW3N5bXRhYi0+c2hfbGlua10uc2hfb2Zmc2V0OwotCXNoc3RydGFiID0gKGNoYXIgKilwaS0+
ZWhkciArIHNlY2hkcnNbcGktPmVoZHItPmVfc2hzdHJuZHhdLnNoX29mZnNldDsKIAogCXJlbGFz
ID0gKHZvaWQgKilwaS0+ZWhkciArIHJlbHNlYy0+c2hfb2Zmc2V0OwogCkBAIC0xNTUsMjMgKzE1
NCwyNCBAQCBpbnQgYXJjaF9rZXhlY19hcHBseV9yZWxvY2F0aW9uc19hZGQoc3RydWN0IHB1cmdh
dG9yeV9pbmZvICpwaSwKIAkJc3ltID0gKHZvaWQgKilwaS0+ZWhkciArIHN5bXRhYi0+c2hfb2Zm
c2V0OwogCQlzeW0gKz0gRUxGNjRfUl9TWU0ocmVsYXNbaV0ucl9pbmZvKTsKIAotCQlpZiAoc3lt
LT5zdF9uYW1lKQotCQkJbmFtZSA9IHN0cnRhYiArIHN5bS0+c3RfbmFtZTsKLQkJZWxzZQotCQkJ
bmFtZSA9IHNoc3RydGFiICsgc2VjaGRyc1tzeW0tPnN0X3NobmR4XS5zaF9uYW1lOwotCiAJCWxv
YyA9IHBpLT5wdXJnYXRvcnlfYnVmOwogCQlsb2MgKz0gc2VjdGlvbi0+c2hfb2Zmc2V0OwogCQls
b2MgKz0gcmVsYXNbaV0ucl9vZmZzZXQ7CiAKLQkJaWYgKHN5bS0+c3Rfc2huZHggPT0gU0hOX0FC
UykKKwkJaWYgKHN5bS0+c3Rfc2huZHggPT0gU0hOX0FCUykgewogCQkJc2VjX2Jhc2UgPSAwOwot
CQllbHNlIGlmIChzeW0tPnN0X3NobmR4ID49IHBpLT5laGRyLT5lX3NobnVtKSB7CisJCX0gZWxz
ZSBpZiAoc3ltLT5zdF9zaG5keCA+PSBwaS0+ZWhkci0+ZV9zaG51bSkgeworCQkJY29uc3QgY2hh
ciAqbmFtZSA9ICI8dW5uYW1lZD4iOworCisJCQlpZiAoc3ltLT5zdF9uYW1lKQorCQkJCW5hbWUg
PSBzdHJ0YWIgKyBzeW0tPnN0X25hbWU7CisKIAkJCXByX2VycigiSW52YWxpZCBzZWN0aW9uICVk
IGZvciBzeW1ib2wgJXNcbiIsCiAJCQkgICAgICAgc3ltLT5zdF9zaG5keCwgbmFtZSk7CiAJCQly
ZXR1cm4gLUVOT0VYRUM7Ci0JCX0gZWxzZQorCQl9IGVsc2UgewogCQkJc2VjX2Jhc2UgPSBwaS0+
c2VjaGRyc1tzeW0tPnN0X3NobmR4XS5zaF9hZGRyOworCQl9CiAKIAkJdmFsID0gc3ltLT5zdF92
YWx1ZTsKIAkJdmFsICs9IHNlY19iYXNlOwoKYmFzZS1jb21taXQ6IDA3YWE0YjAyYmVlZTRhNDU3
ZjRkOTZiM2EyNmQxYTUxZmFhMjUzOGYK

