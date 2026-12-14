Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EDD606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HMqq5IUh;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mstV4b85
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pa/yhRQ9hcDnmKarV4NkeazI3IWmfqu7Ri3+C6dLpIo=; b=HMqq5IUhS5/jzXhtNXkY40AMT4
	VBoBfxqgysbrw8ZbLltPCp/QGFDiWW8WopFFQf8UOxffSATcc4ruqekGE7THcGJYb8w9gP2iFCA9+
	WBc3lvnbdlddgZ5Dwj58dfFzQAi2NM7u4/nRlSxWZf6uk2iyJ97KDWR66UOh/ta+J4o4phNX1oQXM
	au0ZGHWKfWcM1DCtAeMwPjKDeKu+fVq4Cqkime9gCMznU6F+8jTHrZ5RcsV/lehO+6I1Xmro81bA/
	qPhZUlFqWPzA3tUPv3rBrG2GknqunOdyjkrr+Xci8ch3NMNcIJBLmt73pS4j681E0FCwN2FenQogz
	92gWgujQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1T9-00000006hVJ-04Yy;
	Mon, 14 Dec 2026 08:31:39 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1T5-00000006hUg-3O5H
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:31:37 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UQ39900749;
	Mon, 14 Dec 2026 08:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=pp1;
	 bh=Pa/yhRQ9hcDnmKarV4NkeazI3IWmfqu7Ri3+C6dLpIo=; b=mstV4b85IuRC
	/6F58nRx33NOEZSpTv6hiGV8J7N9rtstaidtwNGvMN9FKZzjyPAxCJ7qLQBqMCWe
	2dwxKxq/Nsi9V/Gx1Do1BekJtY/e5PRvIRfMBQukaBFu1pJvRw6vawmvqTEq/yOF
	b+TNqLYndxPnELsFBIifSnB6j1VtEaKs1cGKB3G2tgC77D2ZaUkBKCCvwESaJyg0
	l0OoNXr56MuLEbZ0FdF8ferdH3XjZjI4kWIYSK/H1t8cFpnpfeYJzYjvvyoVug0z
	azDpN6lu87i8dAtZEzUYf56tVsCSr/eXb9LReCiGNu4EU1FCAmwX2SiCiJgBwwS/
	/Er4fA0g3g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw07t9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:31:24 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YMbV2009377;
	Mon, 14 Dec 2026 08:31:23 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjm520-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:31:23 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8VMOK12845648
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:31:22 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 622AF5805F;
	Mon, 14 Dec 2026 08:31:22 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9EFD65805E;
	Mon, 14 Dec 2026 08:31:18 +0000 (GMT)
Received: from linux.ibm.com (unknown [9.126.150.29])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:31:18 +0000 (GMT)
Date: Mon, 14 Dec 2026 14:01:16 +0530
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, kexec@lists.infradead.org
Subject: Re: [PATCH v3 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
Message-ID: <ax-pVGhhomu3ohdX@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
 <20261214042153.1520534-10-srikar@linux.ibm.com>
 <sashiko-outbox-267801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-267801@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1fa95d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=8xcTUoSD6k1SlggB-ZwA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: ipWyUpRr8cBTXaUPy0vZPiv6m3H8rvZO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX+m2NxHVge6mV
 idrHpqQtuLA7uZNyu0N9rRPzoUyJh48viXbD8Xyzyl6XvD99sdTs4QgCJ1jy3bMBLR8rLGvHajs
 oaNTQpDq1511908SiUEuQIQtiJ1rmWw=
X-Proofpoint-GUID: Sjb9jbmRohGvkaNqTaO4pEo9YKmodLyV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX6HD6Su3gPtYy
 uhADLlfwKNgxKB0VSQXNf+9EB8JFLFdNjwd99ZOMnLMPPxmKEmZYmHzBG5/ny2UjI2pAEBKtEvF
 efE+dub+gqQO7hFCxS7yaoVX9EsqA9IESaDDxl8ZdRlh2snMUPjHN7u2HreKCDsA6V7y9jI3Pj2
 Ke8xCWg6z4IDJFMOD4Cs8TYzkeKcMjbeH66vLQGw2vwICRWbYG7FYP8jRn19MkJmsaEQQCIT1wC
 bwmMZW5qrwqtfFC/YgHYwB+PjgpVmedzgkzHn7hph43mSSAoS3QXf443b5DcwkAkEhJKld5w9HT
 V8m7qp0oEmvubkOIMBa+RrXUtUe8SVjekC0LVh8y/DZ4waUhtHbh0+Odlg/PHCAIbPgNQ3ypqZa
 iByMqHxK/AlhKojqSkiqBdcLEEj0Zz1n1ktFl48tQIoY0etSW+/5Iq2md8iadXpmas/Gasy1SsZ
 oQhGQhlWLEyZJEeHx4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_003135_852659_203E88D2 
X-CRM114-Status: GOOD (  23.17  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* sashiko-bot@kernel.org <sashiko-bot@kernel.org> [2026-12-14 04:33:48]:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] powerpc/pseries: cpu_add_remove_lock held across
>   crash_update_hotplug()
> --
> 
> commit 2d10e00229c964577e6d9626d1697e26de1f5350
> Author: Srikar Dronamraju <srikar@linux.ibm.com>
> 
> powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
> 
> This commit calls crash_update_hotplug() from pseries_add_processor() and
> pseries_remove_processor() so the crash FDT is updated when CPU cores are
> added to or removed from the partition via DLPAR.
> 
> > diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > index 9c23d234b4e1f..4164d5c7102b5 100644
> > --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> > +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
> 
> [ ... ]
> 
> > @@ -281,6 +284,9 @@ static int pseries_add_processor(struct device_node *np)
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
> > @@ -320,6 +327,8 @@ static void pseries_remove_processor(struct device_node *np)
> >  			printk(KERN_WARNING "Could not find cpu to remove "
> >  			       "with physical id 0x%x\n", thread);
> >  	}
> > +	crash_update_hotplug(ppc_crash_update_fdt, &arg);
> > +
> >  	cpu_maps_update_done();
> >  }
> 
> [Severity: Low]
> Does crash_update_hotplug() need to be called while cpu_add_remove_lock is
> held?
> 
> Both pseries_add_processor() and pseries_remove_processor() call it before
> cpu_maps_update_done().  crash_update_hotplug() waits on __crash_hotplug_lock
> and can sleep up to 100 times with fsleep(1000) when kexec_trylock() is
> contended (for example during a concurrent kexec_load).
> 
> Holding cpu_add_remove_lock across that stalls concurrent CPU hotplug
> operations such as cpu_up() and cpu_down().  ppc_crash_update_fdt() only uses
> fdt_arg->dn and kexec_crash_image, so moving crash_update_hotplug() after
> cpu_maps_update_done() in both functions avoids holding the lock across it.
> 

Keeping crash_update_hotplug() inside cpu_maps_update_begin() /
cpu_maps_update_done() is intentional: it serializes the incremental FDT
add/remove updates with cpu_present_mask changes so that a concurrent
remove and re-add of a CPU core with the same node name cannot reorder
the FDT updates and leave a present core missing from the crash FDT.
This also matches the existing cpu_add_remove_lock -> crash_hotplug_lock
ordering used by the cpuhp path in kernel/crash_core.c.

Infact this  done on your review comment
https://sashiko.dev/#/patchset/20261208062522.536576-7-srikar@linux.ibm.com?part=3
which reads

[Severity: Medium]
Should crash_update_fdt() run before cpu_maps_update_done() here, matching
pseries_add_processor()?

pseries_smp_notifier() runs under the of_reconfig_chain read lock after
of_mutex is dropped, and ofdt_write() in /proc/powerpc/ofdt does not hold
device_hotplug_lock.  Dropping cpu_add_remove_lock before calling
crash_update_fdt() allows a concurrent CPU re-add to race with removal:

CPU0                                CPU1
pseries_remove_processor(np1)
  set_cpu_present(cpu, false)
  cpu_maps_update_done()
                                    ofdt_write() ("add_node")
                                      pseries_add_processor(np2)
                                        cpu_maps_update_begin()
                                        set_cpu_present(cpu, true)
                                        crash_update_fdt(add=true)
                                        cpu_maps_update_done()
  crash_update_fdt(add=false)
    remove_cpu_node_fdt()  <-- deletes re-added node

Because remove_cpu_node_fdt() matches by node basename, the delayed
removal deletes the re-added CPU node from the crash FDT while its CPUs
remain in cpu_present_mask, risking kdump failure on that CPU.

Moving crash_update_fdt(&arg) before cpu_maps_update_done() matches
pseries_add_processor() and preserves the existing lock order.


> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261214042153.1520534-7-srikar@linux.ibm.com?part=3

-- 
Thanks and Regards
Srikar Dronamraju

