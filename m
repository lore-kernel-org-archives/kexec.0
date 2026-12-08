Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFF0606A32F
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05mEeI6H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KqUQ7nJP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=; b=05mEeI6HQGFmDx4d50ZbtIYBOb
	/PLiapt2Z0whG92jeKKjV2nA+v1/HP4vLaxFMig8HpA437X4Tcuu8BfTFsqv8iX0n0LL98MC4X4+I
	SbjtvFnuYrqH0qpi47x5ab6XGF+MUwxXIBe24bY495PddbuMTwMY1bUN8KbudwJQ9v2jUp2rAsjC/
	rsz9ErDXieVpjRLRaA9CPjFny+GF4P3LmfjnBkPBSZ6ZaEo+kA5Nuao+VbSneDfiNDjImeFGznLiQ
	h/HtXlZy80O7T/xH5uMlAJAn++AV/pDfUNVN/1z2d5JiOpdl2XL34XJgcg5PmAATDfaGojT0ckp/g
	2EPpiIgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalH9-000000080vx-0Ewt;
	Tue, 08 Dec 2026 02:49:55 +0000
Received: from mail-pj2-x02.google.com ([2607:f8b0:4864:39::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalH5-000000080ur-25Wi
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:49:53 +0000
Received: by mail-pj2-x02.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso1294290a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698190; x=1797302990; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=KqUQ7nJPIEpYGBs9yrc10b2GEMS4/y+Kmo3/bgu8MPz79p+Uhk4KSieeYvalXBPrMr
         FEsiTJn4LbKVKpFlSPQgaok77yZ7whfE7MMcZh0RBr3tUCNE2E+WfBR3cfxKRN6cKvxX
         dvUGBzVW4bz/+vjumquXqkmg7+SRrCcH9BzevtOrmuQ/ERLizzLy+0513ZAfZBe7DKMT
         SWVnEMY0xT/jZfQtzO001fGxbh7HkB0w2Oj5FT0Ik3xbhtivb6aW9vZvN+P5p/4aPWNc
         RfN+7dDPtGYo5OmV1xoqWxthWRuGXpm53DYPNhAPYwlDCkFXlK/V8eXPVJYe7rW7648Y
         wjYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698190; x=1797302990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAhXLaD8J5D3nt5RV+QsHI2hZGIkeaty5ryTw9jJgkw=;
        b=U+WQxBZ7I0P4uGDaTfnOns0ojkpf6Vn8Qec9kV2ZF6PcymLyLV2meyvAwaPWTXKMNO
         msn3kimmU+Sjsb9rjVhrl+6oZSUNlcZ1TT+RScT8yahTcbyWWjAsNdR5iPBN8I4Fy+ZI
         bI+XwXwIY9VOF0k6il2i1dxvZk03PVIx9M7+pR72lgsQKr4HKZFiJf/ceJnkhMyOQOY7
         tjylKOhHgK1ob0ySQev1LptpX5az+mpA84AUbqObxrDQUZpOcj1cwWJAtIJ91NFYNZnT
         XGOY3rn3/+kpaw+mQXvEd8JV2KdF8IdU/lvMFOw/4IUIFW9Gfg8JvyMTpNHJA2DVJAyf
         jylg==
X-Forwarded-Encrypted: i=1; AL+hErFNt3Gbjx5/RIoxqwVzyQAskLvPZihCiTosPcqGKSiFpd0ybUXwX0p7YjHfL2Dr+ij0jZWFVA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGNGV7j/JWVPb5eQNseGNV1uxyscSqSHmszHDfizjZ1bIcpo6f6
	LHy5PZKDpPPfMv2GyMZPOoy/8Vvz9IX7JGgzYuJ0Py+Vn2Oax08hjjIl
X-Gm-Gg: AZFdTZcmN9v6tXIkQy3qixTQaYbqIz5pGFdGl37MZ2loashEQJvfAooh7dh/REpkuoV
	cMPOvrd+hTqNjiQyGuKcBd7PA6BQJZE0T683nXug831odf96F8Afu9Gt1yPjT5fa3F+7rtzuKxi
	2WDKmoRsxdZ2Hc6kNspHfirZ01nY4odVWNUy2sIsoZzESHbKcl0+rtp2g3H+Dt6FtIMRC3B6/Xv
	P9jEmd1Y2s+z6qB+e64NBoSJiU6SkFIMmThJw0cBRhtHKo8GrcZRy1Lz5YKXuI138J7FA+iUc+2
	wndzOyR/l4IBM3PvVfIIOejnDcpu8AVmgTbKiBvG6Qny8yUSK3JqANdqkfVvvu5PUCh9OawGMKt
	iSogEfRGeyPfGHuu6MXy5aw9DAxmYpqUttuD8iV165+wGYAVv+yyVKPZoy4mNstNiUPxTyCWY8Y
	RKssIcJ1QmP4tCOAMGZBpUxpKzltOAUs9WCwpY/4T1t3LcvJkS5ISyv4Ts1Ut/yyj9fjj3em+fB
	blbg3JxIBfhiJ+B3fts01hmfWmQot0fTwgx6XVf42QuBRc0qtC4daRuO5efPXJvqNwfgct0/zpC
	h182QpgYpeDHvsryQd3BSOvrO8EOSP0rQVsleR+vAcs=
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr10356825a91.61.1796698189546;
        Mon, 07 Dec 2026 18:49:49 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:49:48 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 0/8] kdump: reduce vmcore size and capture time
Date: Tue,  8 Dec 2026 10:49:24 +0800
Message-ID: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_184951_556928_CEBA2B0B 
X-CRM114-Status: GOOD (  12.39  )
X-Spam-Score: -1.8 (-)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

On SoCs that carve out large firmware-owned reserved memory (GPU,
camera ISP, ...), kdump currently dumps those carveouts as part of
system RAM even though their contents are firmware state that is not
useful for kernel crash analysis.

ACPI systems already filter reserved memory out of the vmcore through
their existing path: firmware reports those carveouts as unusable in
the EFI memory map, they get MEMBLOCK_NOMAP set in memblock.memory
(is_usable_memory(), efi-init.c), and the ELF header builder has
always skipped nomap regions; only DT-based systems currently fail
to filter these regions, which is what this series addresses.

This series introduces a MEMBLOCK_NODUMP flag (suggested by Rob) in
memblock to filter reserved memory on DT-based architectures. A new
flag is needed because MEMBLOCK_NOMAP can only express regions without
a linear mapping, while MEMBLOCK_NODUMP can filter regions that are
linearly mapped. Reserved regions are marked MEMBLOCK_NODUMP by default
so kdump omits them; reusable CMA regions are different because their
pages are handed back to the buddy allocator and may carry crash-relevant
data.

Since the reserved memory regions are filtered out, the vmcore is
smaller in size and faster to produce.

The series is based on linux-next and is organized as follows:

Patches 1-3: Preparation and bugfixes: switch riscv crash_mem to
             memblock, fold the duplicated per-arch memblock walks
             into the weak defaults, and serialize crash header
             preparation against memory hotplug.
Patches 4-7: NODUMP infrastructure: switch crash_core to
             for_each_mem_region(), introduce the MEMBLOCK_NODUMP
             flag, add a dumpable flag to struct reserved_mem, and
             mark /reserved-memory entries with MEMBLOCK_NODUMP.
Patch 8:     Skip MEMBLOCK_NODUMP regions when building the vmcore
             ELF header.

v10 -> v11:
1. Patch 7: reworked per Sashiko review feedback [1], the marking now
   runs from an early_initcall instead of unflatten_device_tree(), so
   the boot-time memblock walkers (KASAN, pKVM on arm64, iomem resource
   registration) no longer observe the NODUMP splits, The Reviewed-by
   and Acked-by from earlier versions are dropped accordingly.

2. Patches 2, 3: minor fixes per review feedback (commit message
   wording, header file ordering).

3. Rebase on the latest linux-next and collect Reviewed-by tag.

[1] https://sashiko.dev/#/message/sashiko-outbox-238578@kernel.org


v9 --> v10:
1. Rebased on the latest linux-next, which includes the
   reserved-memory rework.
2. Patch 7: fix two issues found by Sashiko [2], by skipping
   the NODUMP marking entirely when early reservation fail
   and clamping the marked range to page boundaries.
   The changes only tighten the conditions for marking NODUMP
   and the overall logic is unchanged, so the Acked-by and
   Reviewed-by tags are kept -- Marek, Rob, please let me know
   if you disagree and I will drop them.
3. The remaining x86-specific race in patch 3 found by Sashiko [3]
   (Xen balloon inserting a System RAM resource outside
   device_hotplug_lock) is pre-existing, and fixing it depends on
   resolving other pre-existing issues first, so it will be sent
   separately.

[2] https://sashiko.dev/#/message/sashiko-outbox-181183@kernel.org
[3] https://sashiko.dev/#/message/sashiko-outbox-181179@kernel.org

v8: https://lore.kernel.org/lkml/20261016061549.4181390-1-chenwandun1@gmail.com/
v7: https://lore.kernel.org/lkml/20260922084256.1515554-1-chenwandun1@gmail.com/
v6: https://lore.kernel.org/lkml/20260902073116.802752-1-chenwandun1@gmail.com/
v5: https://lore.kernel.org/lkml/20260806093519.2907771-1-chenwandun1@gmail.com/
v4: https://lore.kernel.org/lkml/20260630074715.4126796-1-chenwandun1@gmail.com/

Wandun Chen (8):
  riscv: build crash_mem ranges from memblock instead of resource tree
  crash_core: fold duplicated memblock arch hooks into the weak default
  crash_core: serialize crash header preparation against hotplug
  crash_core: replace for_each_mem_range() with for_each_mem_region()
  memblock: introduce MEMBLOCK_NODUMP flag
  of: reserved_mem: add dumpable flag to opt-in vmcore
  of: reserved_mem: mark /reserved-memory entries with MEMBLOCK_NODUMP
  crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF
    header

 arch/arm64/kernel/machine_kexec_file.c     | 29 ------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 -----------
 arch/riscv/Kconfig                         |  2 +-
 arch/riscv/kernel/crash.c                  |  2 +-
 arch/riscv/kernel/machine_kexec_file.c     | 33 --------------
 arch/x86/kernel/crash.c                    |  2 +-
 drivers/of/of_reserved_mem.c               | 29 ++++++++++++
 include/linux/crash_core.h                 |  2 +
 include/linux/memblock.h                   |  9 ++++
 include/linux/of_reserved_mem.h            |  1 +
 kernel/crash_core.c                        | 53 +++++++++++++++++++++-
 kernel/dma/contiguous.c                    |  1 +
 mm/memblock.c                              | 16 +++++++
 13 files changed, 112 insertions(+), 94 deletions(-)

-- 
2.43.0


