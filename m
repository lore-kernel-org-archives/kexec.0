Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B950A606A699
	for <kexec@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I+F1rccR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxFhe4n5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=; b=I+F1rccR9KII5t
	CbiSlB6McqwSLSndi+bF2auPan8kPn2b/Ip49KU6e5LnvAN2rpmuwB35KfzgzG6qKWaoKTPATEFUt
	4IGyetSim3aY4E9pgCwRgiEdF+P2gpnTUDjqI/ftS/4GTLrRiqxlhG83hXlxCvsT5Qq3XvIRvzceC
	FrBgjRRG0L31h2q/IPc8u2FFnk24LMPwgYWH4VrtRw7SUalCSnC1zl9622DOs+zgj9YZKeZPJR5yh
	SySs4PcD6uvYTNMdGc1Er+rlk7HiSOQJpHc4i1XdgCUa12QIi314pQPTjMCDG4DOfHxR8ZbyCedcD
	hwhLK4o0O+caUvvlUNYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiynl-00000006Fu9-1hRJ;
	Wed, 30 Dec 2026 18:53:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiyni-00000006FsZ-1lKf
	for kexec@lists.infradead.org;
	Wed, 30 Dec 2026 18:53:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B89F619E4;
	Wed, 30 Dec 2026 18:53:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770E51F000E4;
	Wed, 30 Dec 2026 18:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656809;
	bh=f/a0GvPFpNxLtOqAz3NIZlOQZtokHDo590QSGEB9UPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxFhe4n5ZxREaiEkw0TgPbXZi/mXj3FuqMXxdOQr3KHBKoTzXfrDg7klM559pIzr7
	 UBAzOjYpdJ5boWhJPGbJtiZcheewpku8lY/vd4USeiNxQJRUGxBzBuHr342rts67XG
	 sRRjaeUDZN/2+AckfpK9Ok7++YQcIFcd5s6X/7zfPxnA1cWrRZpR215tNhKJuZ7SZ/
	 rlDu2h9y+NeU1TSCphtowayu46NiWiL7KRTQK+eIDtJB2eDeLhJOgRGFZY1qdez2Hi
	 v7AU4MOHUOTA/m+cWsQK64DEe6JSQhPSZpZamFVIr50Jg435BRJRA0K74xibDwP9/O
	 ZYNMvbiL1qsUA==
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
Subject: [PATCH v2 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Wed, 30 Dec 2026 13:53:23 -0500
Message-ID: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FDT guarantees only four-byte alignment for property values. The
preserved-data and blob-size properties each have a 12-byte header
and an eight-byte value. Their values are 20 bytes apart, so one is
always misaligned for a u64 load.

A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
load in kho_retrieve_subtree(). The same access can fault on machines
that require naturally aligned loads.

Use get_unaligned() to read both properties and to compare the saved
address in kho_remove_subtree().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..0c7dd2e9dbb9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
 		if (!val || len != sizeof(phys_addr_t))
 			continue;
 
-		if ((phys_addr_t)*val == target_phys) {
+		if ((phys_addr_t)get_unaligned(val) == target_phys) {
 			fdt_del_node(root_fdt, off);
 			kho_debugfs_blob_remove(&kho_out.dbg, blob);
 			break;
@@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	if (!val || len != sizeof(*val))
 		return -EINVAL;
 
-	*phys = (phys_addr_t)*val;
+	*phys = (phys_addr_t)get_unaligned(val);
 
 	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
 	if (!val || len != sizeof(*val)) {
@@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
 	}
 
 	if (size)
-		*size = (size_t)*val;
+		*size = (size_t)get_unaligned(val);
 
 	return 0;
 }

