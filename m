Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9567606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pc5zLWSE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwen2Dd/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=; b=Pc5zLWSEHJEwKf
	+Jw0D/3u8gfrYMyAy2KMJGJzGWJSPzy7A+gRtCaK7kVOBrgmArR2Q9pZSES+WxOTtQNeodRQypN2K
	t6BL2u8S1sEP00M14wWjCowEcRg4ZP42OT9wrkeV7cAxJzzNOfH8NcCj74lJucg+jqqKfvfC3faZ3
	N57shI0RdgcqfALoJAQb1F6pw0xFPpi4Icy82A3Og1VughBOOh3s4BhIoksVQ7u7dNuqjkcJVOu23
	QGsJfd4sN41ZtLD8wya4RjzLjrj4asHYLD7sFRK2HXLvVx49EJeKLdFyqS4qMDAqkvFxQS/+qWJsd
	IIO6jmV+zGU6udfuaXvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n8-0000000AlJ9-2PM8;
	Wed, 09 Dec 2026 02:52:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7n5-0000000AlGv-2Jb5
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E4F540DDB;
	Wed,  9 Dec 2026 02:52:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E1D1F00936;
	Wed,  9 Dec 2026 02:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784743;
	bh=9f8fHPfTof/ovUTziUUVrCAqgeWdWo/jQ1MWVFsgQY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gwen2Dd/2DrFaRU8MM5D+yuiH1zBz467DOntFBzdzZleR5Iz+jOayH98oWNWBpN1v
	 PzTfLCPArKygcFgirwzh3B4patkMK/qMMEs5+EmlKF9OKXrFIw9EDhMWQHraC8TyDB
	 gvqE5qhcbX4yzKEu5U69Ex/JabM4tPL43ank4RRlH2hliU2xdbfvtudjo/yT65zu5I
	 q/eTHeUA6Wb7KbqTa7Tl/oKYmRzCizMhrA0NtBsmtFjf2Svxtja4TUNUMdOz4i3+7Z
	 Aqlrr5sex11AcX0SHOMw2tj0YcE5KVHiss+4hPxkl0d1/tICNOzytgHr7uifq8dPW1
	 9vX11z8TvkHiQ==
Message-ID: <sashiko-outbox-257921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when
 building vmcore ELF header
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-9-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-9-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:21 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] of: reserved_mem: undeclared reserved_mem_reserve_failed breaks
  build
- [Medium] crash_core: PowerPC vmcore header builders do not skip
  MEMBLOCK_NODUMP
--

commit 32968be8d45a90273c50affa99e51585da83b69a
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header

This commit updates crash_should_skip_region() to also exclude
MEMBLOCK_NODUMP memblock regions when building the vmcore ELF header.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index 394a0bbcd01e8..edb3947fc3138 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr=
_ranges)
>  }
> =20
>  #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
> -/* Exclude NOMAP regions from the vmcore. */
> +/* Exclude NOMAP and NODUMP regions from the vmcore. */
>  static bool crash_should_skip_region(struct memblock_region *reg)
>  {
> -	return memblock_is_nomap(reg);
> +	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
>  }

[Severity: High]
Does this series build with CONFIG_OF_RESERVED_MEM enabled?

In drivers/of/of_reserved_mem.c, fdt_mark_reserve_mem_nodump() from commit
"of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP"
checks reserved_mem_reserve_failed, which is never declared anywhere.

__reserved_mem_reserve_reg() only logs early_init_dt_reserve_memory()
failures, so removing the check without tracking them would let unreserved
static regions be marked MEMBLOCK_NODUMP and omitted from /proc/vmcore.

[Severity: Medium]
Should PowerPC's vmcore header builders also skip MEMBLOCK_NODUMP regions?

PowerPC selects ARCH_KEEP_MEMBLOCK and OF_RESERVED_MEM, so
fdt_mark_reserve_mem_nodump() splits memblock.memory with MEMBLOCK_NODUMP,
but PowerPC does not use crash_should_skip_region().

Instead, get_crash_memory_ranges() in arch/powerpc/kexec/ranges.c and
fadump_populate_elfcorehdr() in arch/powerpc/kernel/fadump.c iterate via
for_each_mem_range(), which skips MEMBLOCK_NOMAP but not MEMBLOCK_NODUMP.

Because add_mem_range() and sort_memory_ranges(*mem_ranges, false) do not
merge adjacent ranges, PowerPC still dumps MEMBLOCK_NODUMP regions while
emitting extra fragmented PT_LOAD headers for each split region.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D8

