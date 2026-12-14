Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD7B606A32E
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0NNNRkK+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5HJHiMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XwgUfXqQ/Qw7DZ/O/X4+Fs4DQjFr/2sp+7isc9opr2o=; b=0NNNRkK+5Ee8xN
	EtUBX7d0MzGN0xAUWLVJmgudJxKvqaW6dVwO51W1w7bwpfCPM2QBGfWjOrSruLGXknjNpCt9MF+yi
	/B5H/S9eWtRgmJkGFKji/nHMYHMISQ0AFMOtPBPfVCYCr4RDe7aoQxQCwwT46aum98FHbLB0FSjHH
	TrwKAjIgKXQ7IQcXzc3MvcTDhPqlbZyjUQZof/1qazPHuVzT0zlWQmQ/M8mVg9h0EqapI9z5vskbL
	VQx0DeKNzqGWZBycgzL6YxHBfJXd12CDM6nLq6xDZOS/g1hos4xqylK8gWy9FbYmPE26mVFbxdCqB
	b+MoO8C6NYD/KEQ59gGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1iD-00000006l1f-0Fls;
	Mon, 14 Dec 2026 08:47:13 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1iC-00000006l11-23FO
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:47:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72CE5601F8;
	Mon, 14 Dec 2026 08:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BF61F01564;
	Mon, 14 Dec 2026 08:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238031;
	bh=XwgUfXqQ/Qw7DZ/O/X4+Fs4DQjFr/2sp+7isc9opr2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H5HJHiMbta6qoEr2t2QKSXg+A7UQwfFVJRTSQ1uSyt4Mp7U40aXL/nPUE1SMaLxTL
	 P+q2xUhOR7qw93UbZjxcSCCgmmXBy5m25AwkxwqL/fUUzTYKkbPK3brBtuphafKHwT
	 cWKUfY0BogKIPhrzA3FgxZEqTMXELxpleqOGC0pASQKINXsrOTqXBUHiIeJerG8lmF
	 TpQ1DnQmX2YLknTTGm0ANpB2F5zYJaHoF/FCOt7VS9Gp1/s2iroRBAhq/hAiE3h3xw
	 qyG23vXCqpgEb9BVp1U+Om/HQCRN5nlgKH5ZFBesuUL9eYH1UiI3Kz7+t5aVhGWSL0
	 A6V99FzYjCYCg==
Message-ID: <sashiko-outbox-268151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] powerpc/mmu: do MMU type discovery before
 crashkernel reservation
To: "Sourabh Jain" <sourabhjain@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com, hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com, haren@linux.ibm.com, kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org, akpm@linux-foundation.org
In-Reply-To: <20261214083544.156366-2-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
 <20261214083544.156366-2-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:47:08 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] powerpc/prom: dt_cpu_ftrs_scan() allocates memblock before
  reservations
--

commit 976ef5752fda9ca3cb651601ac02b4d062936f82
Author: Sourabh Jain <sourabhjain@linux.ibm.com>

powerpc/mmu: do MMU type discovery before crashkernel reservation

This patch splits MMU type discovery out of mmu_early_init_devtree() into
mmu_early_init_type() and moves CPU feature scanning and MMU type discovery
earlier in early_init_devtree() so that early_radix_enabled() is usable
during crashkernel reservation.

> diff --git a/arch/powerpc/kernel/prom.c b/arch/powerpc/kernel/prom.c
> index d218c8cc1f736..c4ef8739f619e 100644
> --- a/arch/powerpc/kernel/prom.c
> +++ b/arch/powerpc/kernel/prom.c
> @@ -852,6 +852,22 @@ void __init early_init_devtree(void *params)
>  	if (PHYSICAL_START > MEMORY_START)
>  		memblock_reserve(MEMORY_START, int_vector_size);
>  	reserve_kdump_trampoline();
> +
> +	DBG("Scanning CPUs ...\n");
> +
> +	dt_cpu_ftrs_scan();
> +
> +	/* Retrieve CPU related informations from the flat tree
> +	 * (altivec support, boot CPU ID, ...)
> +	 */
> +	of_scan_flat_dt(early_init_dt_scan_cpus, NULL);
> +	if (boot_cpuid < 0) {
> +		printk("Failed to identify boot CPU !\n");
> +		BUG();
> +	}
> +
> +	mmu_early_init_type();
> +
>  #if defined(CONFIG_FA_DUMP) || defined(CONFIG_PRESERVE_FA_DUMP)
>  	/*
>  	 * If we fail to reserve memory for firmware-assisted dump then

[Severity: High]
Can dt_cpu_ftrs_scan() overwrite unreserved firmware or boot memory now
that it runs before early_reserve_mem() and fadump_reserve_mem()?

On PowerNV systems with ibm,powerpc-cpu-features, dt_cpu_ftrs_scan() ->
dt_cpu_ftrs_scan_callback() allocates temporary storage with
memblock_alloc_or_panic(). That allocates top-down and zeroes the pages,
so the later memblock_free() cannot undo the overwrite.

On bare-metal HV systems, hash__setup_initial_memory_limit() leaves
memblock.current_limit at MEMBLOCK_ALLOC_ANYWHERE, so allocation starts at
the top of DRAM.

At this point in early_init_devtree(), early_reserve_mem() has not yet
reserved OPAL reserved-ranges at the top of RAM (nor the live FDT, initrd,
or fadump crash area), so zeroing these pages can silently corrupt
firmware runtime memory and cause boot failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214083544.1563=
66-1-sourabhjain@linux.ibm.com?part=3D1

