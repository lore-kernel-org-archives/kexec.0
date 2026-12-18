Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1FA606A31D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 06:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z0j9XQzc;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dOkg8DQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2Q0KKYGZl/XDhqBpfLICeGDFEfRR9SGux1QbeNCJNFY=; b=Z0j9XQzcicQBsM7PeLqi3bIK1+
	h3Krf6lxrAJKx/QxiB1rnATEdlKcXqfORsa+llza5zBugMdBVDdU/QKn0RVyANaydt1N8x811h5rt
	6NlLW6mndsQB+6lRkSViGYJrX9/MiPxP7T5nfX6fgBXRsvDmLLvbOXmQy8XKSlK3XLyNrq0Wz7HvX
	rlodygWVe7O6/nAYvVcaEJ4QhPUS+c9iPEFnHks7g/dFeF+wAOIVLq2X4v9g5+/8u3iQIcsQBXEz6
	ubjyyNZANkDwqFDxTTRcNYU70JopCAty68+hkuSrJU4XZg6mv+4i2Z9qFlxZbd4HOleImMdXd9n9h
	2wYxb8oQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRIB-00000001JIm-3jFV;
	Fri, 18 Dec 2026 06:18:11 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRGO-00000001Ihc-1NUN
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 06:16:47 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40MS5247012;
	Fri, 18 Dec 2026 06:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=2Q0KKYGZl/XDhqBpfLICeGDFEfRR9SGux1QbeNCJNFY=; b=dOkg8DQfganU
	jblqvZqA30XhQkRwQKeixd2xjzDxuaVICw3g5lrox2r+3QbJHbVDEAL9JOYszOWR
	FeO1slHhLUzQ02zGp147toWHUwrkMNhpFHNlRvH3l+yWFyAQHT6E+fXqCpxD2Ydz
	2HJuj8EeFuhJ+rdTd5CDSR6Ej0Heaa14orZgoIg53/vEjCPvh9MEcYMzpnDKuLP4
	Kw/EWonTBcaVLgsAHsSjXqzh02CtGSGfnWTapLO+xk1bY4BUFZ4U+futq42YFIYj
	6eJMq0VNFInsDoGOivKp1l56L2oZFtNsq4DPDLX+GpLi9X+kJRsWFb5yfXCGmTaa
	bE2jSslO2Q==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfwqd8v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:16:00 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nQIH2484879;
	Fri, 18 Dec 2026 06:15:59 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmhp9301t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:15:59 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI6FwxF65405254
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:15:58 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4656F58063;
	Fri, 18 Dec 2026 06:15:58 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D3ACC58059;
	Fri, 18 Dec 2026 06:15:53 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 06:15:53 +0000 (GMT)
Date: Fri, 18 Dec 2026 11:45:51 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org
Subject: Re: [PATCH v4 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
Message-ID: <ayTPl4An5TQYBbXx@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <20261218044203.685330-10-srikar@linux.ibm.com>
 <sashiko-outbox-276745@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-276745@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b24cfa1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=y97F02j8eiN2bhBU_FsA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Pb6TW0hpLsnkbC0bPoU-xl5ZRG6EA_PV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX58ZBNNOo7JtZ
 65GUQyimyFOPS2TE23juD2HQaoIe7tjvzBzqyFrzpTk9b7EUwG7clrd7T6j/ilbVLaZWwnXNTQv
 VFrQfZ9BC6NpCaLqDUpSwNbL8DMINaI=
X-Proofpoint-GUID: BTyeK3Bm_bYzjVEgh_E2_7NI6A9WDS9j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXxZPn9I200gC4
 uKXryts3NZk5YoFJCmqYofX/UdP5JkYFg/Qlf+M3eC1LXTeXzxp3c9rshFAtJefIXPkyYC82Rks
 XT60Ref1D1JIDjr+zWFP1UK/0+9FTfAHg0WgPew7viE3fMyfLsa/FgdFO+UFGvkH9n0IsSDpgBT
 rzm6lj47alqyIOmoWUXyHPM25gbTS1+SjfEcX9GMnw4c+Gyw09dZG0sxKg4l70fGr2Wu9bFufig
 EotssrSddGYh+w8BZybJWRHNP1i87oVEk8xOy7EWB7HzJ7Q5v4ZRskY0IxPdngxwb1aqHyAwC0T
 fQV97d/TTdDpUiObYEh49/ZaxiVYFyMINl8X2cvoHDTlSb/oMPFUTeYugCoNHuSf46mgCl4j47J
 y3on6MpahEZenG+0uMY+nByXp7hps6p6Kon43CK+wrEqRYqa25kWrvvt1rSMuBzaJgCXsnNbBKf
 PXt3SaQhqyymFK7gAVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221625_236832_F4CA6B08 
X-CRM114-Status: GOOD (  21.96  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* sashiko-bot@kernel.org <sashiko-bot@kernel.org> [2026-12-18 05:00:12]:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] powerpc/pseries: crash_update_hotplug() drops FDT update on
>   kexec lock timeout
> --
> 
> commit d298cfa6bce3f802c13b37f65a0f19c74d7fc017
> Author: Srikar Dronamraju <srikar@linux.ibm.com>
> 
> powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
> 
> This commit invokes crash_update_hotplug() from pseries_add_processor()
> and pseries_remove_processor() so the crash FDT is updated when CPU
> cores are added or removed via DLPAR.
> 
> > diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > index c4f7348aa035c..2970db5de713f 100644
> > --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> 
> [ ... ]
> 
> > @@ -283,6 +286,9 @@ static int pseries_add_processor(struct device_node *np)
> >  	}
> >  
> >  out:
> > +	if (!rc)
> > +		crash_update_hotplug(ppc_crash_update_fdt, &arg);
> > +
> >  	cpu_maps_update_done();
> >  	free_cpumask_var(cpu_mask);
> >  	return rc;
> 
> [ ... ]
> 
> > @@ -322,6 +329,8 @@ static void pseries_remove_processor(struct device_node *np)
> >  			printk(KERN_WARNING "Could not find cpu to remove "
> >  			       "with physical id 0x%x\n", thread);
> >  	}
> > +	crash_update_hotplug(ppc_crash_update_fdt, &arg);
> > +
> >  	cpu_maps_update_done();
> >  }
> 
> [Severity: Medium]
> Can this permanently drop a /cpus FDT update if crash_update_hotplug()
> races with kexec_file_load()?
> 
> CPU0                                  CPU1
> kexec_file_load()
>   kexec_trylock()
>   kimage_file_alloc_init()
>     setup_new_fdt_ppc64()
>       update_cpus_node()
>   kexec_calculate_store_digests()
>   kimage_load_segment()               pseries_add_processor()
>                                         crash_update_hotplug()
>                                           kexec_trylock() fails x100
>                                           return  <-- FDT update dropped
>   kexec_crash_image = image
>   kexec_unlock()
> 
> crash_update_hotplug() retries kexec_trylock() 100 times with
> fsleep(1000) before giving up without invoking ppc_crash_update_fdt().
> kexec_file_load() holds __kexec_lock across digest calculation and
> segment loading, which can exceed that ~100-200 ms window.
> 
> Because these callbacks apply incremental per-core FDT updates, later
> DLPAR events on other cores will not reconcile a dropped core.  The
> crash FDT then permanently misses the added core or retains the removed
> one until kdump is reloaded, risking capture kernel boot failures.
> 

Yes, after 100 tries we can drop an FDT update. I bounded the loop to 100
iterations because Sashiko flagged unbounded retries as a problem, and
forcing an FDT update without the lock after 100 retries would risk
corrupting the image.

In practice it is very unlikely to miss the lock across 100 retries, and
if those fail there is no guarantee another fixed retry count would
succeed. This was also prompted by the earlier review on
https://sashiko.dev/#/patchset/20261209092837.707973-7-srikar@linux.ibm.com?part=1
in response to
https://lore.kernel.org/all/20261209092837.707973-8-srikar@linux.ibm.com.

Dropping the update after bounded retries is a known limitation of
synchronous best-effort updates during long kexec_file_load() calls;
full reconciliation can be addressed in a subsequent patch.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261218044203.685330-7-srikar@linux.ibm.com?part=3

-- 
Thanks and Regards
Srikar Dronamraju

