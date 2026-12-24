Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001E9606A693
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kANzBn/4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVqko0Ye
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=; b=kANzBn/4R7BdPo
	MKbZyyMor+my1ZDaZvzEQwlwOg0KEHMYSyhhwP7gUof0ndT5MdVA5upiuqy9oCjTLkmlekyuk+W9x
	Aceuv9c7pRy4x4i67tdfzdkFqjZI2hXtLlksolit7PQI6XPr4/E87N+VAxaDBS4D2PozX0wEpBVEP
	bIpAT9DaQt9ADJ/wLQjEhcs/hrNpfGmMREz7Cb/NPrXfUUPdde0inim3n1oGUXVMtiKBQwkB4GISg
	Ex/z65jmpdedncY5CCkzAHgdBAi+Sl7/a0446fLE9KDJUQMphNXXmtrqyhleWoeCYWWnG3tJFwan3
	bO1vfc68XDE2523OzfcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJg-0000000FkRH-1dUI;
	Thu, 24 Dec 2026 22:29:44 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJf-0000000FkR0-0Z2k
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 22:29:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8233761164;
	Thu, 24 Dec 2026 22:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84B941F000D9;
	Thu, 24 Dec 2026 22:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151382;
	bh=w/i/9A2irz54QTpH8zGLFSyYZ7qlUz4dvzCI/zMdDoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVqko0YeKUXBjykFQ1i25HgXXOPhR4793SrqH2wr/a7bY7bo09qvtTzq36kG1ro5f
	 fyAcZQPDxx+i4x1308a8tHMKY5BOhO9bRVEi3UA07haWC4ny5yR3oqTEvJtCQWSnPy
	 3n2O0cfE4YJo55sbfsRzc5WuzouWHilKPAFLj9XXG84UV/5uLkBGXcWQAN7DTetWeP
	 GXmxUJyJlShILjKsd1usTHGECV95PG8sh4VJqUrr55Ne8IukwT3yUCRHiqMxsI+GjL
	 fxgkZkl2+m0YbkVeag7Db3B4Q8NeRZKr3JgAQxWaR8tmnvbDjez72xACKcwhcgCXgz
	 iUmEZ1bMrg+6w==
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
Subject: [PATCH v1 1/3] kho: read 64-bit subtree properties with get_unaligned()
Date: Thu, 24 Dec 2026 17:29:36 -0500
Message-ID: <20261224222938.811248-2-tatashin@kernel.org>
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

