Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF99A606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 23:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P34nzAov;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=r1sdJWeH;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Tuo9Pwkp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:References:In-Reply-To
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQ/7BVXgfBS+/CPEKtxMGB7uMvkDWEEZRNhx5npG/b4=; b=P34nzAovTefSxbdlv8gUBuLtox
	hZmGqTKkAH1yRWgcp7SO7JA/Rx0vFDK0B988CpIZjVJ4LvYpHZZX+Ad+wJRTbPVyTZYKTvcQRfAkl
	pwAADsHz0NC+AXaRh0oz00mJWEMiJ18gNF0TBZVdIDmEoWAgOf78x21dQZE1mIAfCsVEFAdOJGrkS
	9DUMErz41y3BXOockNQBzxKJkYCgT58JLFfc2igUBr+jbMk+nldDgaa1oPQ6PaopPGDxrsZ6zfk9s
	jMaS5fIE38BkWYSGW+Ccqryxxb3VGKiyyKE3EFoqT8urm1lgErZ6kGl45/Q/MNLjSKGWp4ZtyqcE7
	nhepa0/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehhj-00000003nMf-3XWt;
	Fri, 18 Dec 2026 23:49:39 +0000
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehhf-00000003nMD-244v
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 23:49:38 +0000
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBqVh93909098;
	Fri, 18 Dec 2026 23:49:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=AQ/7BVXgfBS+/CPEKtxMGB7uMvkDWEEZRNhx5npG/b4=; b=
	r1sdJWeHqVuzqfg5jePLmPQYzoelk/LqsBbiB9D1oBfV2B2n9KmQXknOpjNzu/mi
	nqXC6jLaN+/MJ27dY/YKdFd1Qaa8BWT4QRXxrk0+RFpzRIRhE9ucJkpR4aGoNX2b
	gfKN7PjplNThOwxdZ0dp8V1vFn+Mv4L+fwbjGnCUOO2q6/828RU4motFgOT0OS3L
	xteRCzYHD4XxnRVnOx0JE5d4J2ysNxvEWepdgUVGBjpGMfuEx9iAqW+wof6r6Af+
	KEC0wEFJpJPBehEahD9JMkyfzND7dnU/ww0Loqa4PNxH98WrxbPGtVXbbgUgugVe
	VwNIsykXdQYuGjdOPmcMcw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeujw4u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 23:49:33 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINSctv3172454;
	Fri, 18 Dec 2026 23:49:32 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013007.outbound.protection.outlook.com [40.93.201.7])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jnd01tjrh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 23:49:32 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YsQbRAfTcj+lBwOmnC7371g4OJn/uSsGbbrGiCJt6DNQduE/k11Bihx32aA51mmvAjnuC9SRLqkuKtUT9ZHE6UpvlW7jAUvPtU5Ch+3UR7MioHUgRNGxonHLBSnxDsLI1djm2LST+5C4+KuSNT048RCuHD/sLJ7MuFQF/gEbOyFs4ho2QMSysUUZo7NxzqfFFFg6iv/P6ILqAI2XOlXnPxoRwYv70bxOs2ko/g/N3fM9O6eMM+gV5jnIZ5JC7vHA3UOJFC3wXamN8BVEUMtOYJpNOBGE3/FJPkj07XYiXBvTHYGW37EiNnq0gpooYLaA575RredHiYmdt4CAJJimWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQ/7BVXgfBS+/CPEKtxMGB7uMvkDWEEZRNhx5npG/b4=;
 b=CSCaPFxWDi5rLD6RSNFxJ8chvgPw650BnaYgJLvMucQ8/VYOMbOddHBsj/1twu7IkcgJuNE9CCBuKj9bdR0siKkjwZuvl8SDSw8BDobREZC5qXnUMan8yGrR6/95EdurDBL1nPu5ZUWMyb5gId+HcoPTS63qQvwyBz0QeUv2DCs7KJjgfoPlnvv/8O8kURf/DRe5DQUozkBoPk5qoVbJscw9E3bMy5FthNWUNeInAY5uFIEErHyqFL8lAWA0hQ0z5Ns/eZfhR3ewLFzxP6RghFPKmLP3sSHZlmGNoe7fp8nX5gDFnuCsvR7Cy4QEfqBSYPbhi1Is4CLe8mN7iU78rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AQ/7BVXgfBS+/CPEKtxMGB7uMvkDWEEZRNhx5npG/b4=;
 b=Tuo9PwkpjEBxGhRosZoHq5lFv3LKK6mJeYGHnMrifJC5+tlWBVuw3LkuCB7/mP6+ncQl0WjsY2TsiWO3aVJdNWCt2WS51TWOvv4iKXlbyM4LWY8TTHDdbo9bfbxdVcTsivc0N65Qvt4s7sRHS3mcdUbj2aYDAZZma3F3YDdRz6A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by MW4PR10MB6419.namprd10.prod.outlook.com (2603:10b6:303:20f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 23:49:27 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:49:27 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: =?utf-8?B?SEFHSU8gS0FaVUhJVE8o6JCp5bC+44CA5LiA5LuBKQ==?=
 <k-hagio-ab@nec.com>,
        Tao Liu <ltao@redhat.com>
Cc: =?utf-8?B?WUFNQVpBS0kgTUFTQU1JVFNVKOWxseW0juOAgOecn+WFiSk=?=
 <yamazaki-msmt@nec.com>,
        "kexec@lists.infradead.org" <kexec@lists.infradead.org>
Subject: Re: [PATCH makedumpfile 0/9] Improvements to makedumpfile
 extensions, plus userspace stack tracing extension
In-Reply-To: <04bbc82d-c9df-4b84-bac8-e7fd77a87206@nec.com>
References: <20260714004550.3698175-1-stephen.s.brennan@oracle.com>
 <7af7b171-88c0-4eb6-a18e-8e64fb4a71c0@nec.com>
 <CAO7dBbX---qP-Bqjza=z2HM4Nxn5+KtB-51WF4mvv++p666JYQ@mail.gmail.com>
 <87tsp539pr.fsf@oracle.com> <38980e2a-d303-42c0-81bd-ae25b52b94a8@nec.com>
 <CAO7dBbUcv5_OW8CJfzGB56U=PO3kbGkX7gz9-E4JEFFU+eVCMA@mail.gmail.com>
 <404ed232-6c8e-4112-b13c-6338156476d3@nec.com> <878q64cy7f.fsf@oracle.com>
 <04bbc82d-c9df-4b84-bac8-e7fd77a87206@nec.com>
Date: Fri, 18 Dec 2026 15:49:24 -0800
Message-ID: <87bj6iw3nf.fsf@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: PH8P221CA0022.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::7) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|MW4PR10MB6419:EE_
X-MS-Office365-Filtering-Correlation-Id: 68bbc00c-8d6f-4da2-39c0-08df5d618d4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261022113327099003|261022075727099003|261102124527099003|10067099003|261026130827099003|261021133027099003|261021130227099003|261026140227099003|261022115727099003|261028144727099003|261021121427099003|261021135927099003|261026135527099003|261022105027099003|261026121527099003|261102123227099003|261021123027099003|261009223027099003|6133799003|4143699003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: x8jnTgAA0+UrjmUATgZ2eNjKYWJaCc2MJ5IWoMcYln5mtuM5hoj2sqatCx3vWuT+1JWCmJjyfT9JI5wwb4G9YVuVOpPaqP2PfI+ISq9RpMQDQnKmSThrlkfWLyqydItb2534aNbC7eNoSS5yUV/Iudd23cF/PeBMLc7sH2cc0a2eKKmb/MJrNsPZ+obkKF8A5fJxfe3pewI2Gp2rUlkt1TcGvNzmhJonLZ0ejPKDLepLW3hXbkfhJggmTRhu3sYUAl+hYUJgKyCnOcvhUiUeUpKfqN5Wxi1AeSVLSzC7x/+cvzkxqXjFfQ67CgefNtvtAD8cO4fcx3FAMntus4NbWQdedtyr22kretn0nGDkEVYpDTI7hNEVes9JB5khPqffjJjYaTt9QceAAF7eCrTUXMWZy/aa8NGgYlyrzWM/TuJ+PaREEZR3a2CmaeEn/JlcvGE6IVPe5Y8W70XPevs7NlEPQ/mrINp0yt8SvcyVxsta2d9RWu4XXMVRq4mXbJPNxu3EHPZLa6LvZG1JSgUjs7ukS4YMM2RipTI9NDD2d8GZN30MpjtZm8ctKSqimSIV5KRtqtlGFk86p7ZIV6+TlX8i/7ZzHdwd969l3oWUs4P21o7ranQ6GhddXb1FR+qnyLltYk8BMXrswZqh81raHgY/xSLfAdXl03QLWVkdNds=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261022113327099003)(261022075727099003)(261102124527099003)(10067099003)(261026130827099003)(261021133027099003)(261021130227099003)(261026140227099003)(261022115727099003)(261028144727099003)(261021121427099003)(261021135927099003)(261026135527099003)(261022105027099003)(261026121527099003)(261102123227099003)(261021123027099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SlJCQXJDK3cvamVWdEF5d001Vm5tV0NzQ1k3YmNRTHpJaUwrVmdUOFF3RFkr?=
 =?utf-8?B?dVE3LzVlaGwydXcwTE80UUVaMElVbjZqN0s3VHZKRDR1d2lUR0JOL1BOUDU5?=
 =?utf-8?B?R3R6UHpoQ0VlMkpIMWJDdjZwNjIrZkJSK1Z5dS8rM0R6K0l6WDNqaVQ4Ukhv?=
 =?utf-8?B?NG02NkYzWEZSNkRSUFRUUjVDWTRXVVFvYXowY2lQd2hwYng4ckxObjRIVzBq?=
 =?utf-8?B?bFUzdzdoWUQwMEFiN1RjN3BITy8zSGV5dUJ0d1l0RStscVRpMU42R2xaOGpI?=
 =?utf-8?B?T3VwQ1NjbHZKcys2SlNnRmswNDhJZkF5SXNzNXNhVEdRczJPcTJkSHFQWlg3?=
 =?utf-8?B?cTM4czI5di9qM0plR2VPeVZYcUF4TkcwVmQweDNDUTErVXZZWithSkFwZ1VG?=
 =?utf-8?B?SkVKcmk1QWVqV1B3aG1NYk9SM3dVeVVIZ0h3dmJ4QXVrWi93SUY1NWFoSzU3?=
 =?utf-8?B?S29Da0t5YlI2UE9VaVBJVVkvRzQ1bU1uYk0zR3U0SXRjSmsvVDRCeW8xRG9m?=
 =?utf-8?B?UFBPTEwrc1R1NmxTZ1pWZDhaN2VSeHVPY1JsTlNzckkzOFpGZklUQUZITlVK?=
 =?utf-8?B?SGE1Umtyd293NEg5SzlkeG1YbHhXNitFZlE2ZW85WUFsYW45d2pXeWpoUW56?=
 =?utf-8?B?LzBHZHNRSFBReDlpWktPN2N6VHM2a1pGcmxKa2pnUjZnclBEZ1Z2OHFJL1d3?=
 =?utf-8?B?S2pUb3c4SkZCZ1RKL0gydXY0Wm00TnJUM1FTMmxVemVDbXlma1JoTEhreUhr?=
 =?utf-8?B?YkpaRFl5ak9VclNkMktuM3p4T1JVdWhxY0ovN2o4YlZiVWtJZ3VuOGJheHZx?=
 =?utf-8?B?R1JKeG9DWDF2U1ZlYmtZR3hLUmQ4WkJ6c1NlMVB2M0s3dithYWw4MElzRFdK?=
 =?utf-8?B?Z1QzdzBUQ0svdWNrd25NSnoxQ2VlKzhPdGg1UEtDYXZCOHVtKzZMaVVSWW1k?=
 =?utf-8?B?WFBzVnhjaUdiQVVrSndwRHZNblI0TjZpQTlSU0gyQnd5Z09mRlRsQUMrNGV5?=
 =?utf-8?B?REFsMzd2ZitsM25FdHZhcWdVaEhUVWdIZWRKdzJqWGVPeklieXJyN0hkbjVo?=
 =?utf-8?B?ZGgrS2FrbnhqTk5ydEJKRWM4TmN1MHpkcTh4QmZNUHRvZVBHMjlkSmR5aXQv?=
 =?utf-8?B?eFF3WEJFNURZd2Z5cmJ6eU9GVGV3eHJvaklKQXQwU2FqbDBiR3ltTjJDWVl2?=
 =?utf-8?B?dWlYZGZsRG1RRndreWc3S1MvUDZkdnlyYjlUa2ZJNUl5WXQ2QWk5YXZIYzdP?=
 =?utf-8?B?dWgwNFdoRndqSWdzNWMwb0gvb1NzOTZoeWRZdFM1cXB3T1VRbzk0RVhOQ1Nq?=
 =?utf-8?B?QllpWkhBbm5lSUNWajJkWHRRcTZXVS9oUlQrUmo5TXNSdlZBRllNQXJxVWVq?=
 =?utf-8?B?S1FUNnl5ekhCbEd4aDY2V052K0V2Nmt4aWw4VGM5Ly9zR3JtNEJXVnVCWDE5?=
 =?utf-8?B?QWlPdEhscjJsOVpXNHZMdE5yK09VMjVHdGZIMTd5Y0NoSGNpMXkzNzA0L1lz?=
 =?utf-8?B?T3EwTUhsT3MySjYyU285WmpGWkl1eXVNM3RUdVFlRzdZYzBPVm9mLzFNMjd5?=
 =?utf-8?B?Smd4aEVkSkkrejY0VHlxelJtOW42S2krd0JGQmJGemhCeFB2SVRwV2NuRjlC?=
 =?utf-8?B?azJwcVBkaGgyZmFmUTVPblVIUExWdFg4cURQLzVaeVZ5RDJnbS9FTnNMbUlS?=
 =?utf-8?B?NmJ3TFA0WVZTSnpVUkpSSS92Slo2Vk8yYjRleWtSaHlsa3ZVejNGRWxzMnhV?=
 =?utf-8?B?dkI4YW4vWTkrTitZWSt2ZWY0Tng5cExjb2RFQ056OWxXNUV6bllpUnhmc2Jm?=
 =?utf-8?B?cDF3ckFNM0l3QmNyQThsWDNWTEZOZFJPU0hrMXd0cGJKMW41UDREM3NMV0Q1?=
 =?utf-8?B?SVAycVRoaG1aUzVsVGVFbGIzdkE4bytxRXVvcUJocTRKVFArOFNQTDFQbzNE?=
 =?utf-8?B?MlVDQUU5S1JSMTR5TFpRY0Ruc1d1UjlEcGRMcE0rNXduZXVIN0taRlo1SXNz?=
 =?utf-8?B?bEJQODB2YnM0R01JNC9zVVNHUlhYQTdZdHlGYjFCekg5ajhGTkdBUWRFVWEy?=
 =?utf-8?B?L1Y5MHc4UkkxYis5clJGemp5TUJkcGJqMC9ReVhMelljUTJKQWlqS3ZjRXI0?=
 =?utf-8?B?K0p1SG5JOEhJY0RHUlp4YmV0NUIxa2U3Wk8rc3JVcmhWVTF6WVY1UC9vUFRP?=
 =?utf-8?B?VDhNT3JrVWRRSnlRYUtSeG1OWFhyNjEyUzAyL0pqdkFiTVlYdVVpck5ZSlhv?=
 =?utf-8?B?cVY0K3ZSZlNlQzlEQlhPRjR4YmpJVjdUWWtvMzkzUGhWTTFHZHpKb0taK1R1?=
 =?utf-8?B?WnRUbkZSSzZDU2VjblBDRTJhS3k4UGg1dGZKdTZ0bVJGREh3NWJhNUhNbS9L?=
 =?utf-8?Q?1+277G2Y9rzCitHE=3D?=
X-Exchange-RoutingPolicyChecked: UtIDpOo2i5Me/8d0YdSDJVYuj01l6AdzhB9oN/g69ETJSgKc6A9dN7WbipXEe0GnJ8nO0/DXsAYp6T2hQnJ4fZMmrtuTag1iq0yN9f5PwAYA2+1dzIxTDQfc5gxp1HfnZy+yyU95ygEp9U9UU3EFc8CFXfGVgfOjIAECX46Ag/dcXVYbE4U//4U2QTRHHTcCgZz4KtRcMs0FaJj01nmgkNhWP6309g4tsjlsDGlxFEBMdtCwFJMV5JCDLD1Mytr1AZFclDrURCKE1Bj6KqXkYaQHuGLTvdTloaNztp3/GQmIaWyJqDArkKM/ZGgNRV0lcuu+O8BikS5yr7fi1uGACQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: vBNWvncWtKj1PifBVNsxDosZ5d+IT0tT+FZcLfHW4pTYGdMeg7Xu6aXrcn1H/CLtJ6ZTKKI04dCghqyOgL+POBIQIdfowOubGRPJ8AGh/cLEYQPA/QDey07Ofehb/nElO6l/ENGMQbgLUdnMYyjl6u/IAiIioDNo0nC/2ULmOSmXoq4HKm89Wtk0yIGQQ5uyQSSNfTiJu2f69FGsllMlUrZnh2hWNCqm1/JarAE+58TkPoTnUpkt6ST15V9pF+TCZVOSY4hCnwkRi7H7NGPK+5vZnBKkPC0ayTqpWOTmBzKiYZAH1D+T2xQ1f/3b1rBcxVYoA1RJ16MF6WlEkpUvB7j8t+PVCoTBYd0i9XS1VUbbY28uTRVTcNzwT049ngftA5Hup3WnnZ84k6FDavgQls7IPHjADOqeTqiVtMV8drLNo92Li7ue7b3BeRQeMenaCdYeMGzrXWXwwR8YVvH7eCcB97Z1A/xWr6JEgFodCVRkjCZRfaJMjPFNTeow/qAPzGw5UzX61WaLGyrapd+P2Vyj8OB6hJCqkv5blkV89i55YIaxseusJt6sS+e9TcLLmYynpQ9jucGQ7BOLNjQnYHSmjxqZiO1iBlCyLefcuA4=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68bbc00c-8d6f-4da2-39c0-08df5d618d4c
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:49:27.6925
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +VG7J89MbwubPBcY/tlejundFLFceUR2BTBoSLVub+4kpVsGxsIDyuR00VLj8U+NAu+84wQnBt3d2cHl132lvhA/64l+oHqq+klp2joksA4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6419
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 mlxlogscore=999 lowpriorityscore=0 malwarescore=0 mlxscore=0 spamscore=0
 suspectscore=0 phishscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180095
X-Proofpoint-GUID: V3tVn3JCqQTvhxRyGUt4zTyejzLzvDTG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX0XouRnHZxf7k
 T+Eli8QkjcweQNQncS9m3F9bVQxYyUm/ho+FVJ2mVQdN+BcczCp6N/vzL0a87u+3A58GT4ptf1k
 0KQ+4i/BIJsSAKfUn81GE6RE0LU1Q7e+x0PWut7gelDU5hX02mSU
X-Proofpoint-ORIG-GUID: V3tVn3JCqQTvhxRyGUt4zTyejzLzvDTG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5NCBTYWx0ZWRfX9QTkFKK5VY2K
 5+ytEEOi130vRCKcaEmToJElsH5bYs8blEgp9fa1xx7GOdSfZw6RmP2fdPuI/ucKNAdKFVs82lC
 nH223kEmXtdhcYmzUvdJuVtVABJjCs8X8smC1bi53mEJuUwx943yheeBX0MGwP+agoikDC7KSfX
 vYfPlGQuPnJpnYx41KZj+KbRiwJDM+MbwDZXRbW9ffk7wd8pVrQC6QmCBc/Sk/lRqt1VwCCSNtU
 ki0EShkrRrx3r2hJ+QTOuoXBNIE7Njy0p2bsf4wIND9y1NmKQD/imqdQ/FjoEUiznPCXARoMDo5
 rSEgrRHXKd9HsFGWoWJJRWMngAGwlDMla6+itw9fsFYsGZrfPwGdLmDKxG+ZTG0fqfs7l8+xYKd
 HTDgfeTk0XH5ROET2wcfUtxdIldQc3LV4vBj7kYnGneeQH7ZFYak9ecPqj4wvaiv1LS3gwQgp9E
 vtsqK2ljwcah4ENGpNw==
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b25c68d b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=BqU2WV_vvsyTyxaotp0D:22 a=NEAV23lmAAAA:8
 a=nrACCIEEAAAA:8 a=QjMOYAYQcGMmApVPb_wA:9 a=QEXdDO2ut3YA:10
 a=WmVTiCyuxqgg3mnwYu6p:22
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_154936_059815_A6ED2F9C 
X-CRM114-Status: GOOD (  15.81  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HAGIO KAZUHITO(=E8=90=A9=E5=B0=BE=E3=80=80=E4=B8=80=E4=BB=81)	<k-hagio-ab@n=
ec.com> writes:

> This Message Is From an External Sender=20
> This message came from outside your organization.=20
> Report Suspicious=20
> =20
> Hi Stephen, Tao,
>
>>>> Thank you for your understanding.  for now, please let me know the
>>>> information of your extension once it's ready.
>>>
>>> Please check my extension link:
>>> https://github.com/liutgnu/mkdf-extension-amdgpu-mm-filtering
>
>> I am working on creating a Github repository for this within the Oracle
>> Github organization for our extensions. This tends to take a while for
>> approvals. May I share the extension URL when it is available? In the
>> meantime, you could use the URL of this patch series (or the v2), which
>> I'll send once we resolve the discussion on Patch 4.
>
> I've updated the wiki page.
> https://github.com/makedumpfile/makedumpfile/wiki
>
> please let me know if there is any update or issue.

Hi Kazu,

I know it's been a long time, but I'm happy to share Oracle's extension
repository:

https://github.com/oracle-samples/makedumpfile-extensions

I'll be maintaining that going forward. If you would place it in the
wiki, I would really appreciate it. Thanks again for your review & help
on this feature, it's been really useful already.

Stephen

