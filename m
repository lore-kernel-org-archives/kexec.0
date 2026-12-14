Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32313606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 09:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aG94ywQf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbBMspvX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Luou4qmU7ljTPsWP/9cdXPQ/YuBZAuVFm9PgkBSW488=; b=aG94ywQfWTzEnd
	m5SR/Ru1XpHOTjvnR7ilx6mryEMfm5yVDQEKDVocIgZzkJlda5bSZvCE7L9BlyTZJn29MZ8dErCCZ
	cxtPrOu4F16YQfWwoZmksCi/9VCKPeIEEOD4K9H3LkDY0tEdVyTzMgyHMsvmxyxzegjpmnntt+6oU
	yQ5kBpM5TYTW2vHYDTPqQ5aUDeBYBVftF5E0R2L0EQnloTBewTc/6YJYXmeIXnwlXD70mRV/ThHKy
	3E0XmiZdowMfhOykttPMT857zVvzUp5umnFdUXvQr0bCABRK/xtBtvgJlMncm1LsXYG2dkA1VlP6R
	z+mAkMAYM88SvnwI4iCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1vA-00000006ml8-3sp0;
	Mon, 14 Dec 2026 09:00:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1v9-00000006mkx-0QbQ
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 09:00:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 74B9641068;
	Mon, 14 Dec 2026 09:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45B11F00936;
	Mon, 14 Dec 2026 09:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238834;
	bh=Luou4qmU7ljTPsWP/9cdXPQ/YuBZAuVFm9PgkBSW488=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kbBMspvXmUyQ5JVzkquf09oGXdMiA5gjNQBo5+f+uvykeCjLLeplwlnStGzpon0YV
	 HRi8oO3YPb9SEsFRWN+uu9gwcLjK956S6q7YhtTD3rArC69T5YDcF/yA4R5r976KSR
	 q4sVA7oMyiW1M0luxmWW0kPn/dHYuy6G/YbUV8RLx2hd3Y2QsDCCiDXz5mqDsA0jOs
	 yj94lcZApafP94qC4Gmv/vY3M5LCUE8bfXFg7cqivV9YgWV0xw3T31oXgsSPyawFy2
	 jRZDyHcKBu6tUOcp+9QaQ8eharoYR7an/HTSF2fxKvWBESJfp4xCwFG6NTLvf4tN/4
	 zBOrvcLLb8/lw==
Message-ID: <sashiko-outbox-268171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] powerpc/kdump: add support for high crashkernel
 reservation
To: "Sourabh Jain" <sourabhjain@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com, hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com, haren@linux.ibm.com, kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org, akpm@linux-foundation.org
In-Reply-To: <20261214083544.156366-5-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
 <20261214083544.156366-5-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 09:00:33 +0000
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

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] powerpc/kdump: dynamic crashkernel allocation runs before
  early_reserve_mem()
- [High] powerpc/kdump: high crashkernel reserved above memory_limit
  before truncation
- [High] powerpc/kdump: high kernel load above 4 GiB truncates 32-bit
  RTAS addresses
- [High] powerpc/kdump: overlaps_crashkernel() ignores crashk_low_res
- [Medium] powerpc/kdump: crashkernel=3D,high fails on 1 GiB systems due
  to skipped retry
- [Medium] powerpc/rtas: missing !CONFIG_PPC_RTAS stub for
  is_rtas_64bit()
- [Medium] powerpc/kdump: high_crashkernel_supported() uses compile-time
  checks
- [Medium] powerpc/kdump: crashk_low_res is not exported to userspace
- [Medium] powerpc/kdump: crashkernel=3D0,low with high breaks pSeries
  kdump
- [Medium] powerpc/kdump: CRASH_ADDR_LOW_MAX exceeds early RMA memblock
  limit
- [Low] powerpc/kdump: get_crash_base() unnecessarily exported without
  external users
- [Low] powerpc/kdump: missing newline in pr_warn() in
  arch_reserve_crashkernel()
--

commit aa9b9b70e26375e18b1b8bf22fe30bfa269e4ddc
Author: Sourabh Jain <sourabhjain@linux.ibm.com>

powerpc/kdump: add support for high crashkernel reservation

This commit adds crashkernel=3DX,high support on PowerPC by defining the
low and high reservation bounds, checking platform eligibility in
high_crashkernel_supported(), and passing the high and low parameters to
parse_crashkernel() and reserve_crashkernel_generic().

> diff --git a/arch/powerpc/include/asm/crash_reserve.h b/arch/powerpc/incl=
ude/asm/crash_reserve.h
> index d1b570ddbf98b..4f2096984736e 100644
> --- a/arch/powerpc/include/asm/crash_reserve.h
> +++ b/arch/powerpc/include/asm/crash_reserve.h

[ ... ]

> @@ -12,5 +14,9 @@ static inline bool arch_add_crash_res_to_iomem(void)
>  }
>  #define arch_add_crash_res_to_iomem arch_add_crash_res_to_iomem
>  #endif
> +#define DEFAULT_CRASH_KERNEL_LOW_SIZE SZ_64M
> +
> +#define CRASH_ADDR_LOW_MAX	RTAS_INSTANTIATE_MAX

[Severity: Medium]
Can setting CRASH_ADDR_LOW_MAX to 1 GiB panic the kdump capture kernel on
pSeries LPARs whose initial RMA is smaller than 1 GiB?

reserve_crashkernel_low() allocates top-down up to CRASH_ADDR_LOW_MAX,
ignoring memblock.current_limit, so crashk_low_res can land above
first_memblock_size (for example, 512 MiB).  setup_new_fdt_ppc64() then
reserves [64 KiB, crashk_low_res.start) in the kdump FDT, leaving no free
pages below first_memblock_size.

During early_init_devtree() in the capture kernel,
setup_initial_memory_limit() caps memblock.current_limit to
first_memblock_size on dual Hash+Radix kernels and mmu_early_init_devtree()
does not lift it until after move_device_tree().  When the FDT must be
relocated (such as with a non-16 MiB-aligned crashkernel=3D500M,high),
memblock_alloc_raw() cannot reach crashk_low_res and panics.  Clamping
CRASH_ADDR_LOW_MAX to the initial RMA when non-zero would avoid this.

> +#define CRASH_ADDR_HIGH_MAX	memblock_end_of_DRAM()

[Severity: High]
Can CRASH_ADDR_HIGH_MAX reserve crashk_res above memory_limit and leave it
unbacked?

early_init_devtree() calls arch_reserve_crashkernel() before aligning
memory_limit down to 16 MiB and calling memblock_enforce_memory_limit().
When booting with mem=3D<limit> (or when total DRAM is not 16 MiB-aligned),
top-down allocation up to memblock_end_of_DRAM() places crashk_res in the
truncated tail that memblock_enforce_memory_limit() immediately removes
from both memblock.memory and memblock.reserved.

Subsequent kexec_load/kexec_file_load in kimage_load_crash_segment() or
shrinking /sys/kernel/kexec_crash_size in crash_free_reserved_phys_range()
then operates on PFNs with no valid struct page backing.

[Severity: Medium]
Does crashkernel=3DX,high fail to reserve any memory on a 1 GiB system?

When total RAM is 1 GiB, CRASH_ADDR_HIGH_MAX equals CRASH_ADDR_LOW_MAX
(RTAS_INSTANTIATE_MAX).  In reserve_crashkernel_generic(), the initial
search over [1 GiB, 1 GiB) fails and the fallback to low memory is skipped:

kernel/crash_reserve.c:reserve_crashkernel_generic() {
	...
	if (high && search_end =3D=3D CRASH_ADDR_HIGH_MAX) {
		search_end =3D CRASH_ADDR_LOW_MAX;
		search_base =3D 0;
		if (search_end !=3D CRASH_ADDR_HIGH_MAX)
			goto retry;
	}
	...
}

Because search_end equals CRASH_ADDR_HIGH_MAX, the retry in [0, 1 GiB)
never runs and crashkernel reservation fails even though low memory is
available.

[Severity: High]
Is it safe to load the pSeries kdump kernel above 4 GiB when RTAS call
sites still truncate physical addresses to 32 bits?

With CRASH_ADDR_HIGH_MAX set to memblock_end_of_DRAM(), elf64_load() places
the kdump kernel and its static BSS and text above 4 GiB on LPARs with more
than 4 GiB of RAM.  Even with 64-bit RTAS, va_rtas_call_unlocked() reads
arguments as __u32 and populate_rtas_args_64() sign-extends those 32-bit
values.

Callers such as pSeries_nvram_read() (nvram_buf), __fetch_rtas_last_error()
(rtas_err_buf), and smp_startup_cpu() (generic_secondary_smp_init) pass
__pa() of static symbols through 32-bit rtas_call().  Truncating those
addresses above 4 GiB causes RTAS to DMA into the crashed primary kernel's
memory below 4 GiB or start secondary CPUs at bogus addresses.

> diff --git a/arch/powerpc/include/asm/kexec.h b/arch/powerpc/include/asm/=
kexec.h
> index e02710d6a2e1a..9e676bd3bf033 100644
> --- a/arch/powerpc/include/asm/kexec.h
> +++ b/arch/powerpc/include/asm/kexec.h
> @@ -118,6 +118,7 @@ int setup_new_fdt_ppc64(const struct kimage *image, v=
oid *fdt, struct crash_mem
>  int __init overlaps_crashkernel(unsigned long start, unsigned long size);
>  extern void arch_reserve_crashkernel(void);
>  extern void kdump_cma_reserve(void);
> +unsigned long long __init get_crash_base(unsigned long long crash_base);

[Severity: Low]
Does get_crash_base() need to be exported here?  It has no callers outside
arch/powerpc/kexec/core.c, so it can stay static there without a header
declaration.

> diff --git a/arch/powerpc/include/asm/rtas.h b/arch/powerpc/include/asm/r=
tas.h
> index aaa4c3bc1d61b..86f211bdcd508 100644
> --- a/arch/powerpc/include/asm/rtas.h
> +++ b/arch/powerpc/include/asm/rtas.h
> @@ -561,6 +561,14 @@ static inline int page_is_rtas_user_buf(unsigned lon=
g pfn)
>  	return 0;
>  }
> =20
> +static inline bool is_rtas_64bit(void)
> +{
> +	if (rtas_64)
> +		return true;
> +
> +	return false;
> +}

[Severity: Medium]
Won't this break builds with CONFIG_CRASH_RESERVE=3Dy and CONFIG_PPC_RTAS=
=3Dn
(such as 44x/fsp2_defconfig or PowerNV-only kernels)?

is_rtas_64bit() is defined only inside #ifdef CONFIG_PPC_RTAS with no stub
in the #else branch, but high_crashkernel_supported() references it
unconditionally.  Even though !IS_ENABLED(CONFIG_PPC_RTAS) short-circuits
at runtime, C still requires is_rtas_64bit() to be declared.

> diff --git a/arch/powerpc/kexec/core.c b/arch/powerpc/kexec/core.c
> index dc44f11be353e..11b94a204dde4 100644
> --- a/arch/powerpc/kexec/core.c
> +++ b/arch/powerpc/kexec/core.c

[ ... ]

> @@ -104,35 +105,61 @@ static unsigned long long __init get_crash_base(uns=
igned long long crash_base)
>  #endif
>  }
> =20
> +static bool high_crashkernel_supported(void)
> +{
> +	if (!IS_ENABLED(CONFIG_PPC64))
> +		return false;
> +
> +	if (!IS_ENABLED(CONFIG_PPC_PSERIES) &&
> +	    !IS_ENABLED(CONFIG_PPC_POWERNV))
> +		return false;
> +
> +	if (!early_radix_enabled())
> +		return false;
> +
> +	return !IS_ENABLED(CONFIG_PPC_RTAS) || is_rtas_64bit();
> +}

[Severity: Medium]
Should high_crashkernel_supported() check runtime firmware features instead
of compile-time Kconfig options?

Standard multiplatform PPC64 kernels enable both CONFIG_PPC_POWERNV and
CONFIG_PPC_PSERIES (which selects CONFIG_PPC_RTAS).  Because PowerNV has no
/rtas node, is_rtas_64bit() returns false and high crashkernel is always
disabled on PowerNV in multiplatform builds.  Conversely, a PowerNV-only
build without CONFIG_PPC_RTAS would allow high crashkernel on other Radix
PPC64 platforms such as Microwatt.

Both early_init_dt_scan_rtas() and early_init_dt_scan_opal() run before
arch_reserve_crashkernel(), so checking FW_FEATURE_OPAL versus
FW_FEATURE_LPAR with is_rtas_64bit() would reflect the running platform.

>  void __init arch_reserve_crashkernel(void)
>  {
> -	unsigned long long crash_size, crash_base, crash_end;
> +	unsigned long long crash_size, crash_base, crash_end, low_size =3D 0;
>  	unsigned long long kernel_start, kernel_size;
>  	unsigned long long total_mem_sz;
> +	bool high =3D false;
>  	int ret;
> =20
>  	total_mem_sz =3D memory_limit ? memory_limit : memblock_phys_mem_size();
> =20
>  	/* use common parsing */
>  	ret =3D parse_crashkernel(boot_command_line, total_mem_sz, &crash_size,
> -				&crash_base, NULL, &crashk_cma_size, NULL);
> +				&crash_base, &low_size, &crashk_cma_size, &high);

[Severity: Medium]
What happens if the user boots with crashkernel=3DX,high crashkernel=3D0,lo=
w on
pSeries?

parse_crashkernel() succeeds with high =3D true and low_size =3D 0, so
reserve_crashkernel_generic() allocates crashk_res at or above 1 GiB and
leaves crashk_low_res.end =3D=3D 0.  get_usable_memory_ranges() and
setup_new_fdt_ppc64() treat crashk_low_res.end =3D=3D 0 as non-split mode a=
nd
reserve [64 KiB, crashk_res.start) in the kdump FDT, leaving no free memory
below RTAS_INSTANTIATE_MAX and panicking the capture kernel in
rtas_initialize().

>  	if (ret)
>  		return;
> =20
> -	crash_base =3D get_crash_base(crash_base);
> -	crash_end =3D crash_base + crash_size - 1;
> +	if (high && !high_crashkernel_supported()) {
> +		high =3D false;
> +		low_size =3D 0;
> +		pr_warn("High crashkernel unsupported, using standard reservation");
> +	}

[Severity: Low]
This pr_warn() string is missing a trailing newline, which can cause it to
be merged with the next early-boot log line.

> +	if (high) {
> +		crash_base =3D 0;
> +	} else {

[ ... ]

> -	reserve_crashkernel_generic(crash_size, crash_base, 0, false);
> +	reserve_crashkernel_generic(crash_size, crash_base, low_size, high);
>  }

[Severity: High]
Can dynamic top-down allocation here collide with firmware and boot memory
because early_reserve_mem() has not run yet?

In early_init_devtree(), arch_reserve_crashkernel() runs before
early_reserve_mem(), which reserves the FDT, /memreserve/ entries (such as
RTAS allocated top-down in the RMO by prom_instantiate_rtas(), SML, and TCE
tables), firmware reserved-ranges (OPAL/HOMER/OCC), and the initrd.  With
crash_base =3D 0 and high =3D true, reserve_crashkernel_generic() allocates
top-down from CRASH_ADDR_HIGH_MAX and CRASH_ADDR_LOW_MAX while those
regions are still unmarked in memblock.reserved.

Loading a kdump kernel can then overwrite live firmware or boot structures,
and shrinking /sys/kernel/kexec_crash_size invokes
crash_free_reserved_phys_range(), which only skips RTAS pages and frees any
other overlapping pages into the buddy allocator.

[Severity: High]
Should overlaps_crashkernel() also check crashk_low_res now that a low
crashkernel region can be reserved?

Because reserve_crashkernel_low() runs before early_init_fdt_reserve_self(),
crashk_low_res can overlap initial_boot_params.  move_device_tree() relies
on overlaps_crashkernel() to relocate the FDT out of crashkernel memory,
but overlaps_crashkernel() only checks crashk_res, leaving the live FDT
inside crashk_low_res where shrinking /sys/kernel/kexec_crash_size will
free its pages to the buddy allocator.

[Severity: Medium]
How does userspace kexec_load discover crashk_low_res?

arch_add_crash_res_to_iomem() returns false, so neither crashk_res nor
crashk_low_res is added to /proc/iomem, and export_crashk_values() only
exports crashk_res to /proc/device-tree/chosen.  Without crashk_low_res
exported, kexec-tools using kexec_load cannot add the low region to the
capture kernel's usable memory or exclude it from vmcore ELF headers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214083544.1563=
66-1-sourabhjain@linux.ibm.com?part=3D4

