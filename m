Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9612D606A338
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 10:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vwe7Qsh/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wxwi5Vvu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fI0tcZKzO2qS6fE9B+iZI3j9jchxM0CEhjwRplMDYpw=; b=vwe7Qsh/Xy+w9nMxMMo/1Llgpt
	nIZZjCOwtlR81zeHFvX/nAN41vEGQHl6UNMLuUeplPAwpCrpkIOan3Ym9LqZH+UPT5KlfkHQRjDhy
	XXYQtjr/9Khvv9DEnb1Ep53Fel3Vq9KU6DCnvn5HSsk1WR7LIJlT4vnnXZjBIXLr0qXgfMV0G1oFh
	m0mZbzALlWSNUrnHi8pGBA3QgRM3EKWRIrcJamOoJKyL5du7Vy6psrt/Am+Fem/5d2z4YUWK7uyQi
	YRwp5qUnEJdoSge+tA4cC6/OtKmkfmLeZGbIos7ZXQjnCf0EL9IW90P0M3qtpt7nn41NG/CyB9e3E
	L6LB9ufA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDhx-00000005yGx-1Mce;
	Sun, 20 Dec 2026 10:00:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDhv-00000005yGW-0Zeh
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 09:59:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE70043C0E;
	Sun, 20 Dec 2026 09:59:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937B91F000D9;
	Sun, 20 Dec 2026 09:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760798;
	bh=fI0tcZKzO2qS6fE9B+iZI3j9jchxM0CEhjwRplMDYpw=;
	h=From:To:Cc:Subject:Date;
	b=Wxwi5VvukhF9d1zfyjShKoK1WEh/lV0Umk80RSvshbyuuioPLdsRfe0LCdv/utTuz
	 xGydorWknMS87a54KzHDAGspPMICk6zpy0YxPir10bcXWEw4ShCdMGMMy0hA318Gko
	 E7bAEAB4N4qiu4UDbUNLrYi+Ikj6FV/7uHZlkCASg8m07kVcd8iGjkFCu1ehBNd+Nd
	 wmXetqayvp7oRmgcbmbIEz5tQ5qr+jbHDpE2w9PDooJH4t/fQVCdzdR1FCWwZAw+R1
	 X+KC6YvNjBR3pSZtBocYmcQ2uLcS8rW+W9bARbQWQgeKTh7MxEEUX63cE5F2nlKUTk
	 +0nSMV84gu7XQ==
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
Subject: [GIT PULL] liveupdate: updates for 7.5-rc1
Date: Sun, 20 Dec 2026 11:59:52 +0200
Message-ID: <20261220-liveupdate-v7.5-rc1-80d52f3874f2@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git tags/liveupdate-v7.5-rc1

for you to fetch changes up to d9ff51319ccb94098dc7a48ba04c1e4213e3922c:

  selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped (2026-12-14 11:54:09 +0200)

----------------------------------------------------------------
liveupdate: updates for 7.5-rc1

KHO:
* Fix KHO bootmem sizing so that it won't count the same reserved memory twice.
* Drop the handover if preserved memory could not be reserved in memblock to
  avoid freeing that memory to the page allocator while its user still expects
  to restore it.
* A preservation split at a NUMA node boundary is only partially restored.
  Take the order of each chunk from the preservation itself.
* Fix accounting of KHO bootmem in CmaTotal and in /proc/zoneinfo.
* Enable KHO on 64-bit RISC-V.
* Document that KHO is an expert feature that can affect workloads even when no
  KHO kexec is performed.
* Small cleanups: build KHO into a single kho.o, rename and move its files,
  and fix printk formats, stub types and kernel-doc.

LUO:
* A retrieved memfd can be modified before its users, like iommufd, take
  their references.
  Keep it frozen until finish.
* memfd preservation relies on memfd_pin_folios() in a fragile way and pays
  for an extra folio array.
  Walk the page cache directly instead.
* Userspace cannot tell an unsupported ioctl from a bad argument because
  unknown ioctl numbers return -EINVAL.
  Return -ENOTTY for them.
* selftest improvements.

LUO-PCI:
* Add PCI core support for preserving devices: drivers tell the core which
  devices are preserved, and the core keeps their upstream bridges, bus
  numbers, ACS and ARI settings and bus mastering intact.

----------------------------------------------------------------
Merge conflicts:

* With the kexec pull request, in MAINTAINERS and arch/riscv/Kconfig.
  The resolution is to keep the lines from liveupdate:

  MAINTAINERS, "KEXEC" entry:
	F:	kernel/irq/kexec.c

  arch/riscv/Kconfig, "config RISCV":
	select ARCH_SUPPORTS_KEXEC_HANDOVER	if 64BIT && MMU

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
Chen Pei (4):
      riscv: Call early_ioremap_setup() before parsing the DTB
      riscv: Add support for KHO
      selftests: kho: Add riscv support
      selftests: liveupdate: Add riscv support

Chris Down (7):
      kho: count bootmem in zoneinfo's cma after a KHO kexec
      kho: count bootmem in CmaTotal
      liveupdate: Return -ENOTTY for unknown ioctl numbers
      kho: don't use is_kho_boot() to check for inherited bootmem
      selftests/liveupdate: Test ENOTTY for unknown ioctl numbers
      kho: leave inherited bootmem alone if the handover fails
      kho: drop the handover if preserved memory can't be reserved

David Matlack (13):
      PCI: liveupdate: Set up FLB handler for the PCI core
      PCI: liveupdate: Track outgoing preserved PCI devices
      PCI: liveupdate: Track incoming preserved PCI devices
      PCI: liveupdate: Document driver binding responsibilities
      PCI: liveupdate: Auto-preserve upstream bridges across Live Update
      PCI: liveupdate: Preserve bus numbers during Live Update
      PCI: Refactor matching logic for pci_dev_acs_ops
      PCI: Save and restore the ACS Control register and Egress Control Vector
      PCI: liveupdate: Adopt ACS controls in incoming preserved devices
      PCI: liveupdate: Adopt ARI Forwarding Enable on preserved bridges
      PCI: liveupdate: Freeze preservation status during shutdown
      PCI: liveupdate: Do not disable bus mastering on preserved devices during kexec
      Documentation: PCI: Add documentation for Live Update

George Guo (1):
      selftests/liveupdate: Preserve VM workspaces with run-vmtests.sh -k

Mike Rapoport (Microsoft) (12):
      kho: reject zero bootmem scale
      kho: walk bootmem areas in address order
      MAINTAINERS: add kernel/Kconfig.kexec to KEXEC
      kho: skip zero-sized lowmem and global bootmem areas
      arch, kexec: declare kexec and crash capabilities in Kconfig.kexec
      kho: fix bootmem sizing
      kho: docs: update description of bootmem regions
      Merge patch series "kho: fix bootmem sizing"
      Merge patch series "memfd_luo: keep memfd frozen until finish"
      Merge branch 'lu-pci-preservation' into liveupdate-7.5
      Merge patch series "kho: handle failures to reserve preserved memory"
      kho: clarify that KHO is an expert feature

Mukesh Pilaniya (1):
      kho: fix restore order for NUMA-split preservations

Nevzat Kutay Aydoğdu (1):
      selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped

Pasha Tatashin (4):
      Merge patch series "riscv: Enable kexec handover and live update"
      MAINTAINERS: add irc channel for live update and kexec
      MAINTAINERS: update Pasha Tatashin's email address
      MAINTAINERS: update mailing list for live update

Pratyush Yadav (Google) (8):
      liveupdate: luo_file: allow keeping private_data from retrieve until finish
      mm/memfd_luo: don't use memfd_pin_folios()
      mm/memfd_luo: keep memfd frozen until finish
      kho: build KHO objects into a single kho.o
      kho: use acronym for KHO .c files
      kho: move kho_{block,radix_tree}.h into include/linux/kho/
      kho: use unsigned long for kho_preserve_pages() and co when KHO=n
      kho: fix kernel-doc return for kho_alloc_preserve()

Sasha Levin (1):
      selftests/liveupdate: include <termios.h> for TCGETS

Srivatsa S. Bhat (Microsoft) (1):
      MAINTAINERS: Add missing files to KEXEC and KHO subsystems

Thorsten Blum (1):
      kho: Remove redundant 0x prefixes

Xiaotao Zeng (1):
      liveupdate: drop redundant lower-bound check in luo_session_ioctl

 Documentation/PCI/index.rst                        |    1 +
 Documentation/PCI/liveupdate.rst                   |   35 +
 Documentation/admin-guide/kernel-parameters.txt    |   16 +-
 Documentation/admin-guide/mm/kho.rst               |   15 +-
 Documentation/core-api/kho/index.rst               |   37 +-
 Documentation/core-api/liveupdate.rst              |    5 +
 MAINTAINERS                                        |   43 +-
 arch/arm/Kconfig                                   |   12 +-
 arch/arm64/Kconfig                                 |   36 +-
 arch/loongarch/Kconfig                             |   20 +-
 arch/m68k/Kconfig                                  |    4 +-
 arch/mips/Kconfig                                  |   12 +-
 arch/parisc/Kconfig                                |    8 +-
 arch/powerpc/Kconfig                               |   30 +-
 arch/riscv/Kconfig                                 |   29 +-
 arch/riscv/kernel/setup.c                          |    2 +-
 arch/s390/Kconfig                                  |   28 +-
 arch/sh/Kconfig                                    |   16 +-
 arch/x86/Kconfig                                   |   48 +-
 drivers/pci/Kconfig                                |   14 +
 drivers/pci/Makefile                               |    1 +
 drivers/pci/liveupdate.c                           | 1017 ++++++++++++++++++++
 drivers/pci/liveupdate.h                           |   72 ++
 drivers/pci/pci-driver.c                           |    9 +-
 drivers/pci/pci.c                                  |  173 +++-
 drivers/pci/pci.h                                  |    5 +
 drivers/pci/probe.c                                |   16 +-
 drivers/pci/quirks.c                               |   58 +-
 include/linux/kexec_handover.h                     |    6 +-
 include/linux/kho/abi/pci.h                        |   96 ++
 include/linux/{kho_block.h => kho/block.h}         |    0
 .../linux/{kho_radix_tree.h => kho/radix_tree.h}   |    0
 include/linux/liveupdate.h                         |   11 +-
 include/linux/pci.h                                |    7 +
 include/linux/pci_liveupdate.h                     |   72 ++
 kernel/Kconfig.kexec                               |   42 +
 kernel/liveupdate/Kconfig                          |   15 +
 kernel/liveupdate/Makefile                         |   12 +-
 kernel/liveupdate/kho_block.c                      |    2 +-
 kernel/liveupdate/{kexec_handover.c => kho_core.c} |  353 ++++---
 .../{kexec_handover_debugfs.c => kho_debugfs.c}    |    4 +-
 .../{kexec_handover_internal.h => kho_internal.h}  |    6 +-
 kernel/liveupdate/luo_core.c                       |    4 +-
 kernel/liveupdate/luo_file.c                       |   11 +-
 kernel/liveupdate/luo_internal.h                   |    2 +-
 kernel/liveupdate/luo_session.c                    |    8 +-
 mm/memblock.c                                      |   11 +
 mm/memfd_luo.c                                     |  405 +++++---
 tools/testing/selftests/kho/riscv.conf             |    9 +
 tools/testing/selftests/kho/vmtest.sh              |    3 +-
 tools/testing/selftests/liveupdate/config.riscv64  |    3 +
 tools/testing/selftests/liveupdate/liveupdate.c    |   40 +
 tools/testing/selftests/liveupdate/run-vmtests.sh  |   18 +-
 tools/testing/selftests/liveupdate/vmtest.sh       |   10 +-
 54 files changed, 2372 insertions(+), 540 deletions(-)
 create mode 100644 Documentation/PCI/liveupdate.rst
 create mode 100644 drivers/pci/liveupdate.c
 create mode 100644 drivers/pci/liveupdate.h
 create mode 100644 include/linux/kho/abi/pci.h
 rename include/linux/{kho_block.h => kho/block.h} (100%)
 rename include/linux/{kho_radix_tree.h => kho/radix_tree.h} (100%)
 create mode 100644 include/linux/pci_liveupdate.h
 rename kernel/liveupdate/{kexec_handover.c => kho_core.c} (88%)
 rename kernel/liveupdate/{kexec_handover_debugfs.c => kho_debugfs.c} (97%)
 rename kernel/liveupdate/{kexec_handover_internal.h => kho_internal.h} (91%)
 create mode 100644 tools/testing/selftests/kho/riscv.conf
 create mode 100644 tools/testing/selftests/liveupdate/config.riscv64

