Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8E6606A320
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/6RCzCy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akm3Ndf3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=; b=m/6RCzCyLGTU6l
	Rcxi+kDhNZ4UUmu4cYlDlbDQM38i4waS95TKhh3wLHDdgXVrxeeUrWGWJvFvR/MCN1Q8QotO3DwUb
	K4brR/oetFx762SintHOcmUEpcynuvgO5Ql3W4iYs1s7Ks6En3L1cQERL1jDr0P9rZ4E8h0Bxkqjx
	oV8viluxbItEPc04kfVy1gG6Vu5eXxTtl54XH/YBhd3dJ4wg6t2O58pgjPUFgycglkSDLDSfulNNg
	okDTUQhJNAdtZ48W0+9gBG+HCqxO9l3rpIX6D2j0aP9P91hwiwcJQEb8V6A0L2CDJgA5HdHrc7OED
	sc49BYTLZHcB0UeJ7Cbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7ms-0000000Al9N-40IS;
	Wed, 09 Dec 2026 02:52:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7mp-0000000Al8v-2xaX
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCAB0605D6;
	Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2991F0092B;
	Wed,  9 Dec 2026 02:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784726;
	bh=MtZ5KqdHV3Wx5BDau3+GHlyNQPfDnAFJeDu2l+Cdcik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=akm3Ndf3YWm3k2PozWyWxwZ2q4k+YsBUK9vdPgbJ0PSS4D/F3JzEbZ0aDNgYHemZG
	 vNrg11UjojTayRriUZ5FiESmMAR6EqTEi3hKOwXnvvObCAz0zwMGhdL6t9fCE6HysS
	 d2bArWUy/YTbDx/HgTYD0bPccjKCZZah1z5ibNorNI9PuGLdJzkoEhji2uLkmSFpoN
	 57tLyesBy307q0fD9KptgO09T5+hscGRW++2qduPXBfm8ZF3IhcyqWgwl7QZiDHZFm
	 OqncG2lzmJeF+hJ/+REe8nkBfHyv9HhGoLeowFIcNKpDemDYgSt7zv7wTjiXDtO6WX
	 gbLkcOHbt4dqg==
Message-ID: <sashiko-outbox-257914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/8] riscv: build crash_mem ranges from memblock
 instead of resource tree
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-2-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-2-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:04 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] riscv: arch_crash_populate_cmem() omits inward PAGE_SIZE
  rounding
--

commit 49bbc3d71715bdf234380df330ac72335a1c7512
Author: Wandun Chen <chenwandun@lixiang.com>

riscv: build crash_mem ranges from memblock instead of resource tree

This commit switches arch_get_system_nr_ranges() and
arch_crash_populate_cmem() from walk_system_ram_res() to
for_each_mem_range(), and selects ARCH_KEEP_MEMBLOCK when CRASH_DUMP is
enabled.

> diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/m=
achine_kexec_file.c
> index 26cd2a8bd0cd3..dad7f02365d3b 100644
> --- a/arch/riscv/kernel/machine_kexec_file.c
> +++ b/arch/riscv/kernel/machine_kexec_file.c
> @@ -37,39 +37,32 @@ int arch_kimage_file_post_load_cleanup(struct kimage =
*image)
>  }
> =20
>  #ifdef CONFIG_CRASH_DUMP
> -static int get_nr_ram_ranges_callback(struct resource *res, void *arg)
> -{
> -	unsigned int *nr_ranges =3D arg;
> -
> -	(*nr_ranges)++;
> -	return 0;
> -}
> -
>  unsigned int arch_get_system_nr_ranges(void)
>  {
>  	unsigned int nr_ranges =3D 2 + crashk_cma_cnt; /* For exclusion of cras=
hkernel region */
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	walk_system_ram_res(0, -1, &nr_ranges, get_nr_ram_ranges_callback);
> +	for_each_mem_range(i, &start, &end)
> +		nr_ranges++;
> =20
>  	return nr_ranges;
>  }
> =20
> -static int prepare_elf64_ram_headers_callback(struct resource *res, void=
 *arg)
> +int arch_crash_populate_cmem(struct crash_mem *cmem)
>  {
> -	struct crash_mem *cmem =3D arg;
> +	phys_addr_t start, end;
> +	u64 i;
> =20
> -	cmem->ranges[cmem->nr_ranges].start =3D res->start;
> -	cmem->ranges[cmem->nr_ranges].end =3D res->end;
> -	cmem->nr_ranges++;
> +	for_each_mem_range(i, &start, &end) {
> +		cmem->ranges[cmem->nr_ranges].start =3D start;
> +		cmem->ranges[cmem->nr_ranges].end =3D end - 1;
> +		cmem->nr_ranges++;
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Can arch_crash_populate_cmem() now emit sub-page-aligned ranges into
cmem->ranges[]?

Previously, init_resources() rounded System RAM inward to PAGE_SIZE before
walk_system_ram_res() read it.  for_each_mem_range() returns raw byte
boundaries from memblock.memory, which memblock_mark_nomap() can split at
sub-page offsets (for example via arch_reserve_mem_area()).

In the capture kernel, process_ptload_program_headers_elf64() rounds
unaligned PT_LOAD headers outward to PAGE_SIZE, so copy_oldmem_page() maps
and reads partial pages shared with adjacent MEMBLOCK_NOMAP regions.  This
violates no-map semantics and can fault on PMP-protected regions.

Rounding each range inward with PAGE_ALIGN(start) and
ALIGN_DOWN(end, PAGE_SIZE), and skipping ranges where start >=3D end in both
arch_get_system_nr_ranges() and arch_crash_populate_cmem(), would preserve
the previous behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D1

