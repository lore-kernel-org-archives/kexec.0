Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7D2606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 22:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hYp0XOMq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORrcvFuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=; b=hYp0XOMqRHcBKu
	zMkFjtd+RRpo9lnG6KoIM09UTIe1kNqsLpkq8jcCUoFo70d/rCBT9aLyJCvmhdPiuo05UcyM/oT7S
	dzjWSZYE6z5760NB0bOwR+L1XUs3LBVdjDHpKfTdoraXvU3zk87+oAXcxfmxz/JLt9m67hULy+LyX
	13S3ceeExAzOOkRqC62Xw3UsI8rruJRCNs+HlLuZftItd7f37l7gs0aduTfSqVp8Zz8mTERGT+mv1
	ijVJ5XW1msWo7Ikh6kCyBBH02HMszHmrZ9SSm1HDNp7ijSFFWczcTII6FqLvraoUwlZw4/LoSXgkg
	T7TcCNzjijTUKlIOPCLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJj-0000000FkTW-29iA;
	Thu, 24 Dec 2026 22:29:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrJg-0000000FkRY-3KMn
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 22:29:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AA0B44757;
	Thu, 24 Dec 2026 22:29:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF7B1F000D9;
	Thu, 24 Dec 2026 22:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151384;
	bh=BaW2DwC9Xq3stqHDcGZyjTbvko6MVErpw4gsLkCvlso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ORrcvFuzF/xK+F3oKSGnEAdSB1fTZJWY51kuPnKwZLDHqM+DWWV4XnmYJlQ6Jcb1c
	 UHAKTUDC1sTkZGpU2tVxGvUGiD2/RBTa87VzUoRWJqk/0MNxprguiuIHrqUepXObZn
	 3bQ5svz3tt9k0BaqAxlOQe7jCbHphWG9DFJdP+dXToIgsWkGmwCxlc9IWRNuR81WLa
	 OYKowEJBmewOMwLghjkl5iDlU9kxsGMyGSmesYzwuoleH+aysmwX4Y0z98bt/znSJp
	 dCHi44noIf5MsQ3A6QFAbjPN2GOigcQAT4zYqTwBHSBH2eTsDkMMprT2RM0vppmx1x
	 T9sxSjqcCbmHA==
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
Subject: [PATCH v1 3/3] of: kexec: remove stale kho properties even without kho support
Date: Thu, 24 Dec 2026 17:29:38 -0500
Message-ID: <20261224222938.811248-4-tatashin@kernel.org>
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

A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
properties in /chosen and can reuse the memory they describe. On the
next kexec it copies its boot FDT, but the code that removes those
properties is compiled out. A third kernel with kho enabled can then
try to revive state at addresses that no longer belong to the handover.

Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
new properties only when the current kernel supplies a handover.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 drivers/of/kexec.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
index bb4e0d9bfd38..2c5e1edc1ed1 100644
--- a/drivers/of/kexec.c
+++ b/drivers/of/kexec.c
@@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
 static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
 {
 	int ret = 0;
-#ifdef CONFIG_KEXEC_HANDOVER
 	phys_addr_t fdt_mem = 0;
 	phys_addr_t fdt_len = 0;
 	phys_addr_t bootmem_arr = 0;
@@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	if (ret && ret != -FDT_ERR_NOTFOUND)
 		return ret;
 
-	if (!image->kho.fdt || !image->kho.bootmem)
+	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)
 		return 0;
 
 	fdt_mem = image->kho.fdt;
@@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
 	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
 				       bootmem_arr, bootmem_len);
 
-#endif /* CONFIG_KEXEC_HANDOVER */
 	return ret;
 }
 

