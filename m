Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7ADA606A320
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mwOutQ2S;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwAF+r+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OQu4jHT1mdkfKt0zYY8TRhxRodqFZK9jQ56gQShOOh0=; b=mwOutQ2SH31xOq
	dz22jzeTP0sXXLT44TlBb8U77fN0VzWaryn3WPoaslyEJS+sIIylgj/0TupnXS9IydPCLRwzYmJTN
	LIbvdHUKjX2AF6LzZseQZtX2KscSbFw6EigHC+TMKPn38OhtKyHMmVJ5CM8EpHQkQiEgj7IjjX+Og
	Ca8f5mUWE8o3V6z6tuqLKt3/iIV5ORdwf9qiDinYzY0+Jnv7NR4zH1rgD2+0ZKsY3WOpJDZ1Gg6W2
	Z1hbPrLa+gBqVgVSB14vGBUUs1Go6W12k51R7Zg0d3zuThma00biQz23BDbd3y2b1FjwSCnVd1ryH
	PCNOh8nXjHiIjbuRevCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n5-0000000AlGu-1xzU;
	Wed, 09 Dec 2026 02:52:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n4-0000000AlFg-0lK5
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 37CC7605D6;
	Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0C11F0092B;
	Wed,  9 Dec 2026 02:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784740;
	bh=OQu4jHT1mdkfKt0zYY8TRhxRodqFZK9jQ56gQShOOh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwAF+r+iYjAzO3VudNm5RJ93KS+Xxwi2AG4GGFXfMYua389y45D9Ga0Esmgs4Ex7a
	 Lfm/Tyf7ZHxHNyfd2I5dCOHy1fRF5qpDC3Mtt5G5/D5zTPWL8s8z71mVK3Gc1reTPr
	 lgXSAEjrzGC6ZTgG5w5Y34PPhp1klgxhbbgLEmALwm9r4qLqDvJbzVJ3cnuZ/5neby
	 CGNhnIZIbgWO7Jop3cYZDsrwifQ0F70Ls++qEzDWGY5hjPio3JTxoLwbme65hmbjA8
	 F93FXYrnkcYrpnjoey66J8cKRzVbgUc184ed/U+VH6qYcORscC1DNOqRQ2zxeITB61
	 tXroPMBSb58jA==
Message-ID: <sashiko-outbox-257920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:16 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] of: reserved_mem: undeclared reserved_mem_reserve_failed breaks
  build
- [High] of: reserved_mem: boot panic in memblock_double_array() on
  LoongArch
- [Medium] of: reserved_mem: unaligned memblock_mark_nodump() splits
  pages mid-page
- [Medium] of: reserved_mem: early_initcall resize hits deferred_pages
  WARN and leak
- [Medium] of: memblock_mark_nodump() can panic on LoongArch without
  memblock resize
- [Medium] of: reserved_mem: lockless memblock_mark_nodump() races in
  early_initcall
- [Medium] of: reserved_mem: early_initcall() precedes PowerPC iomem
  resource setup
- [Low] of: reserved_mem: phys_addr_t overflow in
  fdt_mark_reserve_mem_nodump()
--

commit e4480defaf8eca2c7e2df3ea733e5ff7e79196e4
Author: Wandun Chen <chenwandun@lixiang.com>

of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP

This commit adds an early_initcall() that marks non-dumpable
/reserved-memory regions with MEMBLOCK_NODUMP when CONFIG_CRASH_DUMP and
either CONFIG_KEXEC_FILE or CONFIG_CRASH_HOTPLUG are enabled.

Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]

> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index 8c9d6395d6a39..ce07e894073d4 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -677,6 +677,35 @@ static void __init fdt_init_reserved_mem_node(unsign=
ed long node, const char *un
>  	reserved_mem_count++;
>  }
> =20
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;

[Severity: High]
Where is reserved_mem_reserve_failed declared?  It is not defined anywhere
in the tree, so builds with CONFIG_OF_RESERVED_MEM enabled fail to compile
even when CONFIG_CRASH_DUMP is disabled.

Simply dropping this check would also leave a functional gap: when
early_init_dt_reserve_memory() fails in __reserved_mem_reserve_reg(), it
still returns 0 and fdt_scan_reserved_mem_late() still adds the entry to
reserved_mem[], which would then mark unreserved RAM as MEMBLOCK_NODUMP.

> +
> +	for (i =3D 0; i < reserved_mem_count; i++) {
> +		rmem =3D &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >=3D PFN_DOWN(rmem->base + rmem->size))
> +			continue;

[Severity: Low]
Can rmem->base + rmem->size wrap around to 0 on 32-bit phys_addr_t?

On 32-bit architectures that support CONFIG_CRASH_DUMP and
CONFIG_CRASH_HOTPLUG (such as 32-bit RISC-V), a valid /reserved-memory
region reaching 4 GiB wraps rmem->base + rmem->size to 0, making PFN_DOWN()
evaluate to 0 and silently skipping the region.  Similarly, PFN_UP() wraps
to 0 if rmem->base is within a page of PHYS_ADDR_MAX.

> +
> +		memblock_mark_nodump(rmem->base, rmem->size);

[Severity: Medium]
Should memblock_mark_nodump() receive the page-aligned bounds instead of
the raw rmem->base and rmem->size?

Reserved regions are not guaranteed to be PAGE_SIZE-aligned; for example,
early_init_dt_alloc_reserved_memory_arch() defaults to SMP_CACHE_BYTES
alignment, and DT regions may be 4 KiB-aligned on 64 KiB page kernels.
Splitting memblock.memory mid-page causes later consumers that round
regions inward (such as rmi_init_metadata() and for_each_mem_pfn_range())
to drop boundary pages, breaks single-page memblock_is_region_memory()
checks, and emits misaligned crash PT_LOAD headers.  Passing the inward
page-aligned range [PFN_PHYS(start_pfn), PFN_PHYS(end_pfn)) avoids
sub-page splits.

[Severity: High]
Can memblock_mark_nodump() trigger a boot panic in memblock_double_array()
on LoongArch?

Isolating each non-dumpable region can split memblock.memory into up to
three entries and calls memblock_double_array() once type->cnt + 2 exceeds
type->max.  In memblock_double_array(), the !memblock_can_resize check
panics before checking slab_is_available(), and arch/loongarch never calls
memblock_allow_resize() even though loongson64_defconfig enables
CONFIG_CRASH_DUMP and CONFIG_KEXEC_FILE and platform_init() populates
reserved_mem[].

[Severity: Medium]
On DT-based 64-bit LoongArch systems, can splitting memblock.memory for
mapped /reserved-memory regions overflow the fixed 128-entry initial array?

Previously, mapped (non-no-map) /reserved-memory entries only called
memblock_reserve() and did not split memblock.memory.  Because
arch/loongarch leaves INIT_MEMBLOCK_MEMORY_REGIONS at 128 and never calls
memblock_allow_resize(), adding up to two splits per non-dumpable region
causes memblock_double_array() to panic once memblock.memory.cnt + 2
exceeds 128.

> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);

[Severity: Medium]
What happens if memblock_mark_nodump() triggers memblock_double_array()
while CONFIG_DEFERRED_STRUCT_PAGE_INIT is enabled?

early_initcall() runs after slab is available but before
page_alloc_init_late() disables deferred_pages.  If memblock.memory was
doubled once before slab came up, doubling it again here frees the old
pre-slab array via memblock_free() -> __free_reserved_area(), which hits
WARN(1) because deferred_pages_enabled() is still true, leaks those pages,
and leaves memblock.reserved out of sync with the buddy allocator.

[Severity: Medium]
Is it safe to mutate memblock.memory locklessly from an early_initcall()?

do_pre_smp_initcalls() runs with IRQs, preemption, workqueues, and
deferred page init already active.  memblock_isolate_range() shrinks rgn
in place before memblock_insert_region() inserts the lower half, leaving a
transient missing-RAM hole in memblock.memory:

fdt_mark_reserve_mem_nodump()
  memblock_mark_nodump()
    memblock_isolate_range()
      rgn->base =3D base;              /* transient hole for [rbase, base) =
*/
      <hardirq / preempt>
        deferred_grow_zone()
          ...
            for_each_free_mem_range()  <-- misses [rbase, base) in hole
      memblock_insert_region(...)

An interrupting allocation entering deferred_grow_zone() can permanently
skip initializing struct pages while advancing pgdat->first_deferred_pfn,
or hit a use-after-free on PREEMPT_RT if memblock_double_array() calls
kfree(old_array).  On arm64 and arm, virt_addr_valid() callers such as
free_pages() under CONFIG_DEBUG_VM can also hit VM_BUG_ON during the hole
or memmove() window.

[Severity: Medium]
Does early_initcall() really run after iomem resource registration on
PowerPC?

On PowerPC, add_system_ram_resources() runs at subsys_initcall(), after
fdt_mark_reserve_mem_nodump(), and registers System RAM resources from
for_each_mem_range() with raw byte boundaries.  Splitting memblock.memory
here therefore splits /proc/iomem System RAM entries, and for sub-page
reserved boundaries (such as 4 KiB-aligned regions on 64 KiB-page PPC64
kernels) walk_system_ram_range() rounds each split resource inward,
dropping boundary RAM PFNs so PowerPC's weak page_is_ram() misclassifies
them as non-RAM in devmem_is_allowed(), __phys_mem_access_prot(), and
pseries DDW setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D7

