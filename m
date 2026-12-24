Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE126606A681
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NzXSdYkC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LR+dR3o/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=; b=NzXSdYkCvyD6s6
	WwMDOa8qEAOMnlXYhdQvnfFresDDoisIuocLXHdL58AFj5OaiQyfDrTSEO1hYkPnLT/a6uEsNQi3/
	yyD6szV2xrgfxcjl98FzXApfVGX/3tChzQiSK3NQAcMG5LlyEwwDpEMtwupo6rmIK+L/jQ4PDpf2F
	xxoC2QnpSNJanoe9IIkU9XunUhSK72c0c0d0wNeirl1LuQRBeB7lX5VCP3L0qC6m4iHjzDWfxn5Ni
	OrJJbwswocHVAkh176OHjNdVGt4NxxEOj+7ILKEH4jJHdxPEbMraZw7Mqjmyl+26daPCLpJ6ysGvZ
	DYES2mL563o/fXOw7Ynw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJg-0000000FkRN-1so7;
	Thu, 24 Dec 2026 22:29:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJf-0000000FkR6-31Ls
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 22:29:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76887446A1;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8883A1F000DB;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151383;
	bh=vXN6VCSmBHjbZIOSXlPjP33CYzU4SBXAQ1wAdRzjXCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LR+dR3o/b04qqo2cHsROC8j0XVBGWMi8lXlxEl4ui8t0U0Dm8+sBZeX4Q5TkTdqub
	 YK/Ofjl6jKUm+j1uWm28J+kAgU51e9yGa/0LN4SC5RmXm/lKdiI2d8uRtslBgFdIcF
	 xOeMy/g0fGc1O7H6RtrH3rf15oOEArRGa+YNAdH7CPJ/DQR1CXN8fkYq6KYCs/qoMP
	 SeXqUfPYQYXfpe0j6hvZeG4IQ51vHeFvAqyqNaa12Jnh2PeIQbToRg4gZ5kaacBOS8
	 dtnX2CkPvWawiJHcN2fyRXpjiUlLWWb9OBT1s9hTRLAPboZNk8mM+7nfnPDawcWp8Z
	 SbGLdmvuvtn7A==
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
Subject: [PATCH v1 2/3] mm/memblock: use get_unaligned() for kho memory reservations
Date: Thu, 24 Dec 2026 17:29:37 -0500
Message-ID: <20261224222938.811248-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224222938.811248-1-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

reserve_mem_kho_revive() reads the start and size of a reservation
through phys_addr_t pointers. The two FDT properties are only
four-byte aligned, even when the reserved memory is page aligned.

With CONFIG_UBSAN_ALIGNMENT=y, a kexec with reserve_mem=12M:4096:oops
reports a misaligned load of start. With reserve_mem=4M:4096:log the
shorter node name changes the layout and the load of size is
misaligned instead.

Read both values with get_unaligned() after checking the property
lengths. Use the local copies for validation, diagnostics and
reservation.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/memblock.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/memblock.c b/mm/memblock.c
index 3e356299167c..7728cd5ad2da 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -18,6 +18,7 @@
 #include <linux/memblock.h>
 #include <linux/mutex.h>
 #include <linux/string_helpers.h>
+#include <linux/unaligned.h>
 
 #include <linux/libfdt.h>
 #include <linux/kexec_handover.h>
@@ -2708,6 +2709,7 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 {
 	int err, len_start, len_size, offset;
 	const phys_addr_t *p_start, *p_size;
+	phys_addr_t start, saved_size;
 	const void *fdt;
 
 	fdt = reserve_mem_kho_retrieve_fdt();
@@ -2734,15 +2736,17 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 		return false;
 	}
 
-	if (*p_start & (align - 1)) {
+	start = get_unaligned(p_start);
+	saved_size = get_unaligned(p_size);
+	if (start & (align - 1)) {
 		pr_warn("KHO reserve-mem '%s' has wrong alignment (0x%lx, 0x%lx)\n",
-			name, (long)align, (long)*p_start);
+			name, (long)align, (long)start);
 		return false;
 	}
 
-	if (*p_size != size) {
+	if (saved_size != size) {
 		pr_warn("KHO reserve-mem '%s' has wrong size (0x%lx != 0x%lx)\n",
-			name, (long)*p_size, (long)size);
+			name, (long)saved_size, (long)size);
 		return false;
 	}
 
@@ -2750,14 +2754,14 @@ static bool __init reserve_mem_kho_revive(const char *name, phys_addr_t size,
 	 * KHO reserves the preserved memory, but that happens later. Handover
 	 * failures can leave it unreserved.
 	 */
-	err = memblock_reserve(*p_start, size);
+	err = memblock_reserve(start, size);
 	if (err) {
 		pr_warn("KHO reserve-mem '%s' could not be reserved: %pe\n",
 			name, ERR_PTR(err));
 		return false;
 	}
 
-	reserved_mem_add(*p_start, size, name);
+	reserved_mem_add(start, size, name);
 	pr_info("Revived memory reservation '%s' from KHO\n", name);
 
 	return true;

