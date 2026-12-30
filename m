Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFEA606A68D
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0dNMIcK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrC8pJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=; b=H0dNMIcKM4tmNGyRomy+GY3vBY
	lXshtbY/+XLFLjlQD/hQR2pnx1q/nv3r8MoH1UjabJb6UlARZ3/gkVb5nCRmXEti5W5L4+aB8BDbk
	q3bIXCVqmwHQ1En6VLXsDP6iapfQckNrqhQ1rseOuQdQt6r2khmxkeMShzuA6bHcjoCll1ZN0fz6m
	UDFshIXJYvlVGAgqDKL9WixCDAoa+N9xXcnHWwyJLHQG+NRNbV43BsznREK1nXCPkq8yX0gPLzMSu
	GwT0BdZ/nFA5PvZ/gGw+zVjt6yevbO897p7RV4SmQNt/tG78EK3bCgQwoyON/1QkoCfVkJpB+h01J
	aKQrjrgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiynj-00000006Fst-1CAC;
	Wed, 30 Dec 2026 18:53:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiynh-00000006FsG-2CbT
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 18:53:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89BF860D5D;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589861F000DA;
	Wed, 30 Dec 2026 18:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656808;
	bh=KuV2CJ36B36gF6YsKiz2gwotlpuBaJqVTexupjMCfWQ=;
	h=From:To:Cc:Subject:Date;
	b=MHrC8pJCoLILQszR/CAYEx//j4E9pkTWMloEB1tnoft/T/yXKEh8niWSXbrpmZeNZ
	 WzWvqE5KHZtB2nZPctPJYT+ADCjdqrzp7p24GbFmSYYemEoaYsIKjUCppGkFNrTunL
	 xx35MgG2oeH3ZbAmJ6HcarVBQRjn5A5SUVRpWDtjpXh9+zrGm2iIk249K11M3VSWuN
	 kcR/J131m8cQy3achzYc98oVFqXh9pwzaxqjbHRKxNdR+FALhVjUjsCQlFFsjUM9F5
	 gZiVXxqGQlZRPSjwEN0F+m1LoJOanrdM1mTUb0U5oO+RPMMCIlp0y7JpN7ms1hG8o/
	 XwTezDJHmg2cA==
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
Subject: [PATCH v2 0/3] kho: fix FDT property access and stale handover data
Date: Wed, 30 Dec 2026 13:53:22 -0500
Message-ID: <20261230185325.3308678-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Changes in v2:
- Patch 3: check IS_ENABLED(CONFIG_KEXEC_HANDOVER) in a separate if
  statement before checking the handover fields (Mike Rapoport).
- Collect Chris Down's Reviewed-by and Tested-by tags on all three
  patches (kept on patch 3 since splitting the if does not change
  behavior).

v1: https://lore.kernel.org/all/20261224222938.811248-1-tatashin@kernel.org

Pasha Tatashin (3):
  kho: read 64-bit subtree properties with get_unaligned()
  mm/memblock: use get_unaligned() for kho memory reservations
  of: kexec: remove stale kho properties even without kho support

 drivers/of/kexec.c           |  5 +++--
 kernel/liveupdate/kho_core.c |  6 +++---
 mm/memblock.c                | 16 ++++++++++------
 3 files changed, 16 insertions(+), 11 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

