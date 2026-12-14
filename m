Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092DF606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PZXtklPg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5VcOUj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fVmSZk8AJwPJlirBFkChD36ruJdoD6gtm+PdthD8mCY=; b=PZXtklPgE+A7R3
	G9r9kTp4u8C8SyHvWWHjPXC6u+OqhkeAlaFC8VtZANq8oljghKkKciQFDT4MpD8bRxOHrjxzf0sBF
	4+m9Qm+qXQ5+mKTwjSXbETckg+hZOhFEcTJkIp9uf+9WMpRrYxvy/+qT44c/Z3i0eRxIK1LqAbYxT
	VQ9Vg1jk1WVyiaJc3XHfyJ+va6C+dkE1CfzgFca0YCIxqYMSPAp5uV6OpWC+Vw70PoQMS9pa+aEyx
	TKsViee4DCZ2TQj7ytwjJ4WekJFHKEnqy71X6DI1qUkD8SKgeMAYAXI5q8gGf5Fl260+7CCextCIM
	QPd7ISzXmzMvMARKpxug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1nS-00000006lo5-3BOJ;
	Mon, 14 Dec 2026 08:52:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1nR-00000006lnn-0b3g
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:52:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E293600E4;
	Mon, 14 Dec 2026 08:52:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04841F01563;
	Mon, 14 Dec 2026 08:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238356;
	bh=fVmSZk8AJwPJlirBFkChD36ruJdoD6gtm+PdthD8mCY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h5VcOUj4pdYH7J5Ycrkk0oK0FYdg2ggwZLIop0QA0Tyl6qYkD52Cuq4L9rhPQt1MU
	 /yFey9ZMJnc2b/7ftPMRDIAo2ysLnno7KdsRGJrC62BiZ0cxWknkbonD0VYuweE86V
	 ZG2ZxeqPf4xla7dvflo1/jPJnaTOHz415F6iO7HRFj7QKvoNNbX8Xl4hS7W7llOLln
	 1TPnA4oycMpacwBOzsY2yZYwLPEz8zy9OHtQcXpEWJkdpoatKOncetZ2C2UUk0jMvA
	 hTiPyvqkuXlVzwgI+rZ+Cd+OaA16gfTFK0efTx3El0kvVcCwX8hRLDssutmoLBTDFg
	 FuGzTECg2hvxQ==
Message-ID: <sashiko-outbox-268160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] powerpc/kdump: consider high crashkernel memory
 if enabled
To: "Sourabh Jain" <sourabhjain@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com, hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com, haren@linux.ibm.com, kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org, akpm@linux-foundation.org
In-Reply-To: <20261214083544.156366-4-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
 <20261214083544.156366-4-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:52:34 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] powerpc/kdump: crashkernel=3DX,high with 0,low exposes all low
  RAM as usable
- [Medium] powerpc/kdump: kdump_extra_fdt_size_ppc64() omits
  crashk_low_res LMB entries
- [Medium] powerpc/kdump: overlaps_crashkernel() omits crashk_low_res
  check
- [Low] powerpc/kdump: commit message contradicts diff on /proc/vmcore
  exclusion
--

commit 6b9200550a0313cc6661917abb35468949d6d9c2
Author: Sourabh Jain <sourabhjain@linux.ibm.com>

powerpc/kdump: consider high crashkernel memory if enabled

This commit updates powerpc64 kdump loading, FDT memory reservations,
and usable memory ranges to handle split low and high crashkernel
reservations.

> The next patch adds high crashkernel reservation support on powerpc, so
> kdump setup is updated to handle high crashkernel while loading the kdump
> kernel.

[Severity: Medium]
Should overlaps_crashkernel() in arch/powerpc/kexec/core.c also check
crashk_low_res?

In early_init_devtree(), arch_reserve_crashkernel() runs before
early_reserve_mem() reserves initial_boot_params, so
reserve_crashkernel_low() can overlap the boot FDT.  move_device_tree()
then relies on overlaps_crashkernel() to relocate it.

If the boot FDT is left inside crashk_low_res, shrinking the crashkernel
via /sys/kernel/kexec_crash_size frees the live initial_boot_params
pages (causing use-after-free and FDT corruption), and kdump can
overwrite them.

[ ... ]

>  - Exclude both low and high crashkernel regions from crashkernel memory
>   to prevent them from being exported through /proc/vmcore

[Severity: Low]
Does the commit message match the diff here?  This patch does not modify
get_crash_memory_ranges() or any /proc/vmcore exclusion code;
crash_exclude_core_ranges() in kernel/crash_core.c already excludes both
crashk_res and crashk_low_res.

The third hunk instead updates setup_new_fdt_ppc64() to reserve
[BACKUP_SRC_END + 1, crashk_low_res.start) in the kdump FDT.

[ ... ]

> diff --git a/arch/powerpc/kexec/ranges.c b/arch/powerpc/kexec/ranges.c
> index 539061d14a771..b01e314c19ee8 100644
> --- a/arch/powerpc/kexec/ranges.c
> +++ b/arch/powerpc/kexec/ranges.c
> @@ -517,14 +517,26 @@ int get_usable_memory_ranges(struct crash_mem **mem=
_ranges)

[ ... ]

> +	if (crashk_low_res.end) {
> +		ret =3D add_mem_range(mem_ranges, 0, crashk_low_res.end + 1);
> +		if (ret)
> +			goto out;
> +
> +		ret =3D add_mem_range(mem_ranges, crashk_res.start,
> +				    crashk_res.end - crashk_res.start + 1);
> +		if (ret)
> +			goto out;

[Severity: Medium]
Does kdump_extra_fdt_size_ppc64() in arch/powerpc/kexec/file_load_64.c
also need to account for the DRMEM LMB entries covering
[0, crashk_low_res.end]?

Currently it only budgets linux,drconf-usable-memory entries for
resource_size(&crashk_res).  With 16 MiB LMBs and crashk_low_res.end
near 1 GiB, [0, crashk_low_res.end] adds up to 1024 unbudgeted bytes.

Combined with other unbudgeted FDT properties, this can exhaust the
4 KiB FDT_EXTRA_SPACE slack in of_kexec_alloc_and_setup_fdt() and fail
kexec_file_load() with -FDT_ERR_NOSPACE.

> +	} else {
> +		ret =3D add_mem_range(mem_ranges, 0, crashk_res.end + 1);
> +		if (ret)
> +			goto out;
> +	}

[Severity: Medium]
Can this branch expose all low RAM as usable when crashkernel=3DX,high is
paired with crashkernel=3D0,low?

In that configuration, reserve_crashkernel_generic() allocates
crashk_res in high memory and skips reserve_crashkernel_low(), leaving
crashk_low_res.end =3D=3D 0.  get_usable_memory_ranges() then adds
[0, crashk_res.end] as usable memory.

On multi-GiB pSeries DRMEM systems, kdump_setup_usable_lmb() emits 16
bytes per LMB across that entire span, failing kexec_file_load() with
-FDT_ERR_NOSPACE.  Even if the FDT fits, the kdump kernel must allocate
vmemmap pages for all primary-kernel RAM below crashk_res.start.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214083544.1563=
66-1-sourabhjain@linux.ibm.com?part=3D3

