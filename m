Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1141606A31D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 05:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zEDaVPD0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zl4ZvxUj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hComzgDOOvh98XhrKxfiXeozVrmbJfuRvrO2hBcgNww=; b=zEDaVPD0IEcWaa
	85wg4BBjrzsfxFDFGpGiFUqUt9Aj7NLIXkqDJjgS5o44QyS08tYng+Pm/dFaBIT8Dbuqu1WV8+eXv
	2ADN0pKQEmZAIsQqWyfW932J1QiQSKL9YOH0ROKGzu9GGjnXymsXuIbG/YphPaXA0ssntoNDHvz/K
	+MKM+D0eXb3CV2hT3uuVghr4OBaakgsroMCibjkl7e0SySQxXLIuHrMIbq2cfxlP6nRXV0zNGFnkL
	AEtElqUBnYpF6raMjZ5T0dMgrvTC3GUxtM6keln1Qre3enr/1nGWQnzrs0qJgHEqsIA/QA9t96F+M
	VNzeuFfHpD4dAU4Ju5mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ4k-00000001CSw-2XFk;
	Fri, 18 Dec 2026 05:00:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQ4j-00000001CSq-2pNV
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 05:00:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57FF844512;
	Fri, 18 Dec 2026 05:00:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20BA1F000D9;
	Fri, 18 Dec 2026 05:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570013;
	bh=hComzgDOOvh98XhrKxfiXeozVrmbJfuRvrO2hBcgNww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zl4ZvxUjcV+VFYhEVWhH2tjph5RyrXmjbNwv0BGS0Kuw2h9oBC8kCF/covO0GSbJb
	 izE+egxw9QEFPFRFSamTpaE7/Ad/PQCO420QEpoWhGCYgp6Rm6MkaRaEUcvnr7DMtS
	 urrlwJlQk97kPElx/3U8/NN/jy2l/FdanyrxMnODrasyl1juN4Lgf8xUJDB2SMzqNB
	 Ff/0v3LXBo4lJs6s3Z/jM95VQfHzmPdWGla6OE/O3tj18nd5GmmkxR1fhoXMKJBgPF
	 8DYNYqciI28XwKGsPKDF3ucufxOhTQblbdeKcZMdn379wwXLmm3SA/FhzaG4le3T14
	 c0XU/4yO2msJQ==
Message-ID: <sashiko-outbox-276745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU
 add/remove
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>
Cc: "Anushree Mathur" <anushree.mathur@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Shivang
 Upadhyay" <shivangu@linux.ibm.com>, "Jinjie Ruan" <ruanjinjie@huawei.com>, "Dave
 Young" <ruirui.yang@linux.dev>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261218044203.685330-10-srikar@linux.ibm.com>
References: <20261218044203.685330-7-srikar@linux.ibm.com>
 <20261218044203.685330-10-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 05:00:12 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc/pseries: crash_update_hotplug() drops FDT update on
  kexec lock timeout
--

commit d298cfa6bce3f802c13b37f65a0f19c74d7fc017
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/pseries: Update crash FDT on DLPAR CPU add/remove

This commit invokes crash_update_hotplug() from pseries_add_processor()
and pseries_remove_processor() so the crash FDT is updated when CPU
cores are added or removed via DLPAR.

> diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/=
platforms/pseries/hotplug-cpu.c
> index c4f7348aa035c..2970db5de713f 100644
> --- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
> +++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c

[ ... ]

> @@ -283,6 +286,9 @@ static int pseries_add_processor(struct device_node *=
np)
>  	}
> =20
>  out:
> +	if (!rc)
> +		crash_update_hotplug(ppc_crash_update_fdt, &arg);
> +
>  	cpu_maps_update_done();
>  	free_cpumask_var(cpu_mask);
>  	return rc;

[ ... ]

> @@ -322,6 +329,8 @@ static void pseries_remove_processor(struct device_no=
de *np)
>  			printk(KERN_WARNING "Could not find cpu to remove "
>  			       "with physical id 0x%x\n", thread);
>  	}
> +	crash_update_hotplug(ppc_crash_update_fdt, &arg);
> +
>  	cpu_maps_update_done();
>  }

[Severity: Medium]
Can this permanently drop a /cpus FDT update if crash_update_hotplug()
races with kexec_file_load()?

CPU0                                  CPU1
kexec_file_load()
  kexec_trylock()
  kimage_file_alloc_init()
    setup_new_fdt_ppc64()
      update_cpus_node()
  kexec_calculate_store_digests()
  kimage_load_segment()               pseries_add_processor()
                                        crash_update_hotplug()
                                          kexec_trylock() fails x100
                                          return  <-- FDT update dropped
  kexec_crash_image =3D image
  kexec_unlock()

crash_update_hotplug() retries kexec_trylock() 100 times with
fsleep(1000) before giving up without invoking ppc_crash_update_fdt().
kexec_file_load() holds __kexec_lock across digest calculation and
segment loading, which can exceed that ~100-200 ms window.

Because these callbacks apply incremental per-core FDT updates, later
DLPAR events on other cores will not reconcile a dropped core.  The
crash FDT then permanently misses the added core or retains the removed
one until kdump is reloaded, risking capture kernel boot failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218044203.6853=
30-7-srikar@linux.ibm.com?part=3D3

