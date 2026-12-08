Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE8B606A33E
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 08:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yIqjz+x/;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mJ74VGqv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2szj3RF+89WRclt/djRelUEHBkScBxeBXX67CtRs9C0=; b=yIqjz+x/bQxnT8NUZLaoRKGvE9
	PGXNxemgv5vwKeYUfXowbfoJ/WjbjGiX4QlrlCJjn3H7GbVY5OYrbfZoWK7gn6bMQskloMqOjJEAH
	cCZY8hnUXytQ2loCg3Rqc23MjUAzQKsV/4rAEp/SS74gZWri5s+Vv25u17L/TxnmE/bVAsYdawZT2
	532n1Cw2XwlV+pyi9bieijBdwbgBxly7EpRqqkx8jw9q8LUvExFogdr+lVmKK53pmR+FZ3OrpUYUh
	HViKOPKKUw1uyGzu0/feMnwzwvbt9B0aS9CJpU4Xqao8BSP476TKKElty5zfdkIXFK8RIcMXISF73
	9RFdY0Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqoV-00000008Xrc-1LhX;
	Tue, 08 Dec 2026 08:44:43 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqoS-00000008Xr3-1bNh
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 08:44:41 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUmDW3039982;
	Tue, 8 Dec 2026 08:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:reply-to:subject:to; s=pp1; bh=2szj3RF+89WRclt/djRel
	UEHBkScBxeBXX67CtRs9C0=; b=mJ74VGqvhhkNG7THPjE9uL6jprRErQaD7BsPi
	mlMXYwqtX9UDbghg9u8SPNpj5qfjwj8dmrWW2hvkmV/ty6oZWfRz/dNOKDKPBpi5
	8pZC31XEV2xOM0GHd/syV+xct0xAvO+1RpqisfNE4XOx9BNczZQi5iBeBDsIsyQR
	MIpDUqN70eqx/V4/NYbDDnmafEcfnMMJeoNO3s1HE+b4iio+Ow299Jza48kXU3Iv
	3CEdEVDCfHCcyGG1mTV6ncmJVhQHs3fTRvRSlAwyWTWBbm07WCqFv9YI4efA3RQ2
	xu5NfyyxyJ0PL1xLb5ulh1CVw7XzhKCe5EW5QPzGlRQUKRVeg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3w73x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:44:21 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88f3xe3029639;
	Tue, 8 Dec 2026 08:44:20 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxscf4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:44:20 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88iJP217105522
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:44:20 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B30C65805B;
	Tue,  8 Dec 2026 08:44:19 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C4F258059;
	Tue,  8 Dec 2026 08:44:13 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with SMTP;
	Tue,  8 Dec 2026 08:44:13 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:14:11 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: Baoquan He <baoquan.he@linux.dev>
Cc: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Madhavan Srinivasan <maddy@linux.ibm.com>, chleroy@kernel.org,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Nicholas Piggin <npiggin@gmail.com>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
Message-ID: <axfDW_rgEYKleoUs@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
 <axesSbdHevp1Qe6p@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <axesSbdHevp1Qe6p@fedora>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfXwqEABiT1htA4
 fPma3pnVlyCreBaUr16YSBQgbudfnbjn0IbX4EBFUIVG88Th8ZN6TlEnszi1gQKvz0IV5lgOWKU
 dBQC3/39xxMmnDP1WZO3cZTbCGrYKV6AJv0vCFYFr8RGgBstWEEKi+Sfc35PjP0B3TWyoK4jFNu
 uiqsgwWGn9fy+UwDhFeaLqE/ogVvFn7R4Bp2fQ0+p1Bhd4KPF26tGivVWwXrkPIpVFEA48+pOrS
 HC4zSqDhjlbHu6b5wUjvt3sLSqyGalD0fDud77PC28t7/TDpbqGuFAHT4cFpdIT/b0XQ+f7MFza
 Ht8KRNKRI9B7v+nfp3h8vfQCGKeSX9yef+0/Q2I8ZBcleLm66ZwDKO61GcMZbfRHT4882cdXUYU
 d48+XvGhZTAXFgjtvtgXi4uYA41mTCxQjJgvWt+XZms/wcYCwiwhHbXYLN0kNVYJJQz/iCeVw8b
 CylGC3xgemStpyyt+1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX0B6oTw1hdOCH
 wUBzOTNhlPkz4ZnWPiurtngfm/d/9PtXns07beeei7v8sF5seCi/jruuV9/hS1hE/1Jo7mGsUfe
 DNGa9DGybfnu70KlqkwoxFu4dFZ3r7I=
X-Proofpoint-GUID: NpGUNCunHgYVq4tG3uepVNpCUokNYPkN
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b17c366 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=iu9FNuHPveebsVpPGiEA:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-ORIG-GUID: vMDSsB0tVKBNo_SqH9Nay60yDZQzFXJ5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_004440_423911_4E0E46F1 
X-CRM114-Status: GOOD (  16.04  )
X-Spam-Score: -2.6 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: Srikar Dronamraju <srikar@linux.ibm.com>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Baoquan He <baoquan.he@linux.dev> [2026-12-08 15:05:45]:

Hi Baoquan He,

> On 12/08/26 at 11:55am, Srikar Dronamraju wrote:
> > Some architectures (such as powerpc pseries) modify device-tree CPU nodes
> > during dynamic partition reconfiguration (DLPAR) rather than on generic
> > logical CPU online/offline transitions.
> > 
> > Introduce crash_update_fdt() and an overridable arch_crash_update_fdt()
> > hook so architecture code can update the loaded crash kernel's FDT
> > safely under crash_hotplug_lock() and kexec_trylock() without racing
> > with kexec_load, kexec_file_load, unload, or panic.
> 
> Isn't it that it's added in ppc side, later can be made generic once
> other arch has the same handling? I didn't go though the whole patchset
> carefully, just a brief checking.
> 

Thanks for taking a look at the patch.

Currently crash_hotplug_lock and kexec_trylock aren't exposed to arch
specific code. So either we have to expose the locks for archs to use or
if we keep locks internal to core kexec implementation, then we have to
fallback to provide an arch independent API that can the arch specific API.

I didnt want to expose the locks to the arch or other subsystems.
Even the current update_crash_fdt works similarly.
If you think that would be better or have other ideas, please do let me
know.

-- 
Thanks and Regards
Srikar Dronamraju

