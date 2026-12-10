Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A0F606A31D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 07:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cu3o9MzH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JpfSYaOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=; b=cu3o9MzHvHF/hOT8RafZ/x8hxZ
	jW4sZp39OXvnhm2Zn8zJfbeYbJ9zp5uMMIIzemfuEsCtsdu7eoIp+nLjYPBtbpDyiU15x4xsv9DO/
	fa0otPaXWGQ+jppeea04RXjZo4ja+/kUS+R5qqXXPdJa7Ap1Qqdw2WeWG81sjbHeApDPoWL4hXKRx
	HYfDueZhK01rCqfVX3bh5SmmzyWoP8iNTT9PsAVBi7dHq6ZaODdaAnm7jRKd1EmQgzBTWrjIJny8g
	4pcGuY1T6SVQPCNYyzJAOLnn8aLCs63ldsibihVPT+hlYdLTZhLt3HvWgDip4T1V+2VoxmWrJ5fNT
	+9L9oBYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYrC-0000000E4Ke-3zuC;
	Thu, 10 Dec 2026 07:46:26 +0000
Received: from mail-wr1-x445.google.com ([2a00:1450:4864:20::445])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYr9-0000000E4KE-3mfS
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 07:46:25 +0000
Received: by mail-wr1-x445.google.com with SMTP id ffacd0b85a97d-4d9d71cae48so1455906f8f.2
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 23:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796888780; x=1797493580; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=JpfSYaOnEyF5lP7cG7Mm5s0/NvJEU2GojUURjAiM5G3dgCtRyksXI89gE9MMHYJW9K
         fKkP67474XS4vTedTK3zR/hSRBG6RvHiBA1PYvqOGvKFYAYdoO+gUQzQL+HCsRZC9NrC
         WtV7ZNvcUwwB8rCMN7h3EKvIB/ZpVpaAcXwZEq22T5IQFIGo+/ymsG1Dh9336Uxsy9z2
         d7yaEvafPnTTR2RileB43jQbmrOS62MnWbqtvKmal9kL9GVssh3k18vA1hMhcka4w9C/
         /Pi+BKfaL43c5s0FXLD5AA4iopty2BDrCwr65x85K//UvwB+FN58fwWpm9xorB6KJsBC
         84mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888780; x=1797493580;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=si8EjTbbD8BOfyoX7wYDXR3Utz9tJTxswO2nLb99260=;
        b=lT4MPk5pvNf0vDOiapnomFy02fiM+r73a9d/mshZ0OdntvalS4KSJni1ct/HHLn7DW
         nuJKD5DAk9UlprA4vKK50Z1FvDOVyb58oYX/+YJ9CzOpdqzJh4cBJKXqsoKejd78cLSR
         Uglj40IKegypbZdnmkMqoKJdTPP+2g5AhGPbzkeVIck49Jyyy00zXYqSdoYIm8PnuD0B
         OYT5GknEYjed4SKynNCumRa+NyUOUpyon8oIexSRbLHocnbzdRMQ7c8/ALzdNBMeZyhD
         uLIhOOvQ0muRP3djx8xW7gh+velwz7VrWe6iP7z1Pd+6wNZ5ua9dTZ7/D7qO6eVi5PNi
         c52Q==
X-Gm-Message-State: AB4q+uE9g2HWKuQ7WV6yqeEDfLCguNzDC2qqwcb8s8iaHbkH9fpWVdeU
	wZTJeLBJnhr+LezdZNtwTQNdVYxx8a91ANAVliGOtz394riwEq+TWmowY/3Fhz/n9gXbGIpdF2V
	Uw1HLkeNCov3gyiJbNA==
X-Received: from wroh3.prod.google.com ([2002:adf:f183:0:b0:4a4:9532:3736])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4205:b0:4de:e73b:d356 with SMTP id ffacd0b85a97d-4e04b781e39mr8670573f8f.26.1796888779991;
 Wed, 09 Dec 2026 23:46:19 -0800 (PST)
Date: Thu, 10 Dec 2026 07:46:17 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210074617.442306-1-tarunsahu@google.com>
Subject: [PATCH] mm/memfd_luo: avoid invoking OOM killer when migrating folios
 out of CMA
From: Tarun Sahu <tarunsahu@google.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: kexec@lists.infradead.org, chris@chrisdown.name, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Tarun Sahu <tarunsahu@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_234623_958234_F016FF5B 
X-CRM114-Status: GOOD (  11.91  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_luo_migrate_folio() migrates existing folios out of ZONE_MOVABLE
and MIGRATE_CMA (including KHO bootmem) before preservation using
GFP_USER | __GFP_NOWARN.

Because neither __GFP_RETRY_MAYFAIL nor __GFP_NORETRY is set, an order-0
migration target allocation (including order-0 folios produced after
splitting a large folio) can enter __alloc_pages_may_oom() and invoke
the global OOM killer when non-CMA ZONE_NORMAL has no reclaimable pages
left.

Preservation is a recoverable control-plane operation. If non-CMA memory
cannot be freed through direct reclaim and compaction, failing
preservation with -ENOMEM allows userspace to handle the failure
gracefully instead of killing unrelated tasks.

Add __GFP_RETRY_MAYFAIL to mtc.gfp_mask so the allocator still attempts
full direct reclaim, compaction, and retries, but skips the OOM killer
and returns -ENOMEM to the caller.

Fixes: db8da4fd667e ("mm/memfd_luo: don't use memfd_pin_folios()")
Signed-off-by: Tarun Sahu <tarunsahu@google.com>
---
 mm/memfd_luo.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index b8b995f65e8c..91aa938299b8 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -138,8 +138,12 @@ static int memfd_luo_migrate_folio(struct folio *folio)
 {
 	struct migration_target_control mtc = {
 		.nid = NUMA_NO_NODE,
-		/* Not movable, so the target is neither in ZONE_MOVABLE nor CMA. */
-		.gfp_mask = GFP_USER | __GFP_NOWARN,
+		/*
+		 * Not movable, so the target is neither in ZONE_MOVABLE nor
+		 * CMA. Exhaust reclaim and compaction, but fail with -ENOMEM
+		 * instead of invoking the OOM killer.
+		 */
+		.gfp_mask = GFP_USER | __GFP_NOWARN | __GFP_RETRY_MAYFAIL,
 		.reason = MR_LONGTERM_PIN,
 	};
 	LIST_HEAD(source);
-- 
2.56.1.915.g69d5ec7298-goog


