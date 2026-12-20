Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9AD606A325
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 09:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rhLbFYiP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ouw1Jtdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=; b=rhLbFYiP5Mtmkm4MYXIeFRE/Vg
	AWbWBJYLoE7CZgcWfVbQWF2tzqgnIu/7u/kkKUgl0SJ3VpOtDJL8OjOc6TS4/9aafRT8ryrpRMpW3
	UnpQep4INg3SFf2Ni7nUr37FJH45RjNStOu0vx7qFx92dCux4lG5wVn2oT5JO46KYylFUuoeBew/7
	pfQPhBPGHKEGYHZ+Mv6zVeLUBD/Prw5lpiVjIRDQsma9ABfvvGi/9hg1Te641AjrxBLqTcFdVqqKg
	sCr1VeFEXPJzCnj9dGFLrare/Z9COU5cJ0e4DUVdw9ONOUQ7T6ehlWAdAyob//TDbDetF/jxa5U3N
	aZRUmlcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDhf-00000005yDu-0MQu;
	Sun, 20 Dec 2026 09:59:43 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDha-00000005yDh-3csK
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 09:59:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9CC5B4437C;
	Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE361F000D9;
	Sun, 20 Dec 2026 09:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760777;
	bh=I5j24viFnSFHtrf1mCPFE7TXYKBUsGQqnHOC/HToDrw=;
	h=From:To:Cc:Subject:Date;
	b=Ouw1JtddldJJT4V8t7Gr/Z7C8YHlGO4qxzTJkf4RC1K1H7Ii+lSuG4voq+ffzUgKQ
	 C3X6uUvgZ0I/Ns5pjNT3qVyolJtZTSZpbhwQRV9wMqrhuwRUe8c06oVLtij/ja4h+Q
	 uqdPSd3CIefJzyxS3/VV8/bJp1eOeJJoiNXxb0qPOMbwp1ZM6P8ZxOdsq0y1RSQ1lz
	 2n09jwavof6Pxvl1sCLvMYqdYQYxJ8kAk2doybkcAQC4Teq6K/CYJrSLQmA18/0isU
	 dg0ouFGFZQNGmxQffIqG01trd2FgX0fttZpFpAxcZaKgCHee+pANg5FfhRvkP2CBQH
	 gQU2v+I0rLNQg==
From: Mike Rapoport <rppt@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] kexec: updates for 7.5-rc1
Date: Sun, 20 Dec 2026 11:59:30 +0200
Message-ID: <20261220-kexec-v7.5-rc1-d80ef28c529a@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/kexec-v7.5-rc1

for you to fetch changes up to f37797b0fc77d9813bf935495bd5d9c025f54b9f:

  kexec_core: Clear the unused part of CMA segments (2026-12-03 16:37:54 +0200)

----------------------------------------------------------------
kexec: updates for 7.5-rc1

* The kernel configuration options that let an architecture opt in to kexec and
  crash dump features are copied over several architectures' Kconfig files.
  Declare these options once in kernel/Kconfig.kexec and make the architectures
  select them.

* Systems that already reserve gigabytes with hugetlb_cma= need even more CMA
  for crashkernel=size,cma.
  Let the crash kernel reuse HugeTLB CMA memory and only reserve the
  remainder.

* crashkernel CMA reservations have two problems: an area that fails
  activation is released to the buddy allocator while it is still handed to
  the crash kernel, and several areas with the same name break their sysfs and
  debugfs entries.
  Keep the pages of a failed area reserved and give the areas unique names.

* kexec_file with CMA allocations may place a segment below its required
  alignment or leave stale data in it, so that the new kernel fails to boot or
  purgatory stops on a digest mismatch.
  Fall back to the regular memory hole search for misaligned blocks and clear
  the unused parts of CMA segments.

* On 32-bit architectures with 64-bit phys_addr_t, shrinking a crash kernel
  region above 4GiB frees unrelated low memory.
  Use phys_addr_t in the generic crash_free_reserved_phys_range().

* Add missing files to the KEXEC and KDUMP entries in MAINTAINERS so that
  get_maintainer.pl reports the right people.

----------------------------------------------------------------
Merge conflicts:

* With the integrity tree, in kernel/Kconfig.kexec, reported by Mark Brown:
  https://lore.kernel.org/all/ayAg5CjfVGTRC7lg@sirena.org.uk
  Keep both additions:

     config HAVE_IMA_KEXEC
     	bool

    +config HAVE_IMA_KEXEC_OF
    +	bool
    +	select HAVE_IMA_KEXEC
    +
    +config ARCH_SUPPORTS_KEXEC
    +	bool
    +
     config KEXEC
     	bool "Enable kexec system call"

----------------------------------------------------------------
Han Gao (2):
      kexec_file: Honor the segment alignment for CMA allocations
      kexec_core: Clear the unused part of CMA segments

Jingyi Sun (1):
      kexec: use phys_addr_t in generic crash_free_reserved_phys_range()

Mike Rapoport (Microsoft) (2):
      MAINTAINERS: add kernel/Kconfig.kexec to KEXEC
      arch, kexec: declare kexec and crash capabilities in Kconfig.kexec

Mikhail Zaslonko (1):
      kdump: Give crashkernel CMA areas unique names

Srivatsa S. Bhat (Microsoft) (1):
      MAINTAINERS: Add missing files to KDUMP subsystem

Usama Arif (2):
      crash: keep crashkernel CMA pages reserved if activation fails
      mm/hugetlb: allow crashkernel to reuse hugetlb CMA memory

 Documentation/ABI/testing/sysfs-kernel-kexec-kdump |  3 ++
 Documentation/admin-guide/kdump/kdump.rst          | 22 ++++++--
 Documentation/admin-guide/kernel-parameters.txt    | 16 +++++-
 MAINTAINERS                                        |  7 +++
 arch/arm/Kconfig                                   | 12 ++---
 arch/arm64/Kconfig                                 | 36 ++++---------
 arch/arm64/mm/init.c                               |  2 +-
 arch/loongarch/Kconfig                             | 20 ++-----
 arch/m68k/Kconfig                                  |  4 +-
 arch/mips/Kconfig                                  | 12 ++---
 arch/parisc/Kconfig                                |  8 +--
 arch/powerpc/Kconfig                               | 30 +++--------
 arch/powerpc/include/asm/kexec.h                   |  2 -
 arch/powerpc/kexec/core.c                          | 12 ++---
 arch/powerpc/mm/mem.c                              |  6 +--
 arch/riscv/Kconfig                                 | 28 +++-------
 arch/riscv/mm/init.c                               |  2 +-
 arch/s390/Kconfig                                  | 28 +++-------
 arch/sh/Kconfig                                    | 16 ++----
 arch/x86/Kconfig                                   | 48 +++++------------
 arch/x86/kernel/setup.c                            |  2 +-
 include/linux/crash_reserve.h                      | 14 ++++-
 include/linux/hugetlb.h                            | 12 +++++
 include/linux/kexec.h                              |  6 +--
 kernel/Kconfig.kexec                               | 42 +++++++++++++++
 kernel/crash_reserve.c                             | 61 ++++++++++++++++------
 kernel/kexec_core.c                                |  6 +--
 kernel/kexec_file.c                                |  7 +++
 mm/hugetlb_cma.c                                   | 50 ++++++++++++++++++
 mm/mm_init.c                                       |  2 +
 30 files changed, 289 insertions(+), 227 deletions(-)

