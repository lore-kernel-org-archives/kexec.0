Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D8F606A692
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0BmbjGbS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e38VXRr/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=; b=0BmbjGbSu6Pfh/pW1QkCM3Ze+8
	nRMre5DgM6MwEfujSPJ95KlZGFpmlfjGndi/UvNwjgvkRfTixLIt/Lwk509C0Cx5bOWWAUWZdZ7kJ
	6ptAaP89S9iWW1h1naNVe55TeJD6z1vh//Gu200Po3au4GLpoWEyu0ZHG2748sjenBp3LiHwYu2pm
	Hvu65+KGCgXbe3TDMzeUFE/n098MfGRQiZciU0HQkEptr0Db9EwDwaaAQzIIY61XaTV4JCQZnmBcr
	bL676lhvtdLO41UFTNt6GYmAqbubYXklGso5iO+nMGsknbb2DCJgzn3szDgYy6hsU6f6n1V+NfDJM
	r5ocmCxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJg-0000000FkRC-1DgO;
	Thu, 24 Dec 2026 22:29:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJe-0000000FkQu-0Cr8
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 22:29:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70F1A439A2;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9C11F000DA;
	Thu, 24 Dec 2026 22:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151381;
	bh=5JMGGEcM5aDgDdgOq3kq+eGnKn6sHcsZqo2jgZZiCiw=;
	h=From:To:Cc:Subject:Date;
	b=e38VXRr/xJG7XZv8pvntOe/LbHVoDXtJiYR2qkwCEBZ9TyfbR0SdWqSCA/qn/f7IL
	 s7opvpcWOUPgxzUgQaF71O4B6J0N5wlYkRBekMqSRgW90MzjVJXjPTHlqEl6ICksjV
	 fqEqQ8ip+hRdrVIs8jmKYma1AZugExYLHE6mXsx7N8XhBAqtck3kx58Z0vyfNvSazW
	 8mwWpKO5K+r3tB8hiJhBaWNknzeUvZ0S4nt2tcvMO8EHFoQPHaTUtJ113AwV3JUOtY
	 28xCyhZkXy9ZkgdepjhVvcHI1FACTzSrvHTmJI4Pm+o+aznjg+XanZRiPpEgh49byc
	 XMABxeOiuA8iQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	baoquan.he@linux.dev,
	pratyush@kernel.org,
	robh@kernel.org,
	rppt@kernel.org,
	saravanak@kernel.org,
	tatashin@kernel.org
Cc: devicetree@vger.kernel.org,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v1 0/3] kho: fix FDT property access and stale handover data
Date: Thu, 24 Dec 2026 17:29:35 -0500
Message-ID: <20261224222938.811248-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A couple more fixes from working on kho-ro series...

FDT properties need only be four-byte aligned. With
CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
showed up in memblock. The first two patches use get_unaligned() for
these reads.

The last patch fixes a separate issue with successive kexecs. A
kernel built without kho support can reuse the memory described by
inherited /chosen properties, then pass those properties to the next
kernel. Remove the stale properties when copying the device tree,
even when the current kernel cannot provide a new handover.

The x86-64 QEMU tests covered kexec with and without reserve_mem=.
Host tests using libfdt also checked that the outgoing device tree
drops stale properties with kho both enabled and disabled.

No need to backport these to stable, so no Fixes.

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  4 +---
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 14 insertions(+), 12 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

