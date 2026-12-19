Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DCA606A32F
	for <kexec@archiver.kernel.org>; Sat, 19 Dec 2026 19:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WpIgcgU6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiLvXXzR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=; b=WpIgcgU6w0bp53zUg1XUpJX2XY
	RnJap9Xq+XF6qHjLZCaDlThMkv/ubd0wPqATCx8JXQyLj9nAgyIxZhUk34bcQ1JmJxZ2XSJddmDw3
	tq0TNwmurygby3NuK8VuqBmJOerZCykxRpR7DTZqEqeFOi3HB+jLYgzs4AtN3eg53e/dU2iI3pIQ0
	s96hv5KzklysDw3fZput2uWEAvCtaWoZiOB9NQxAF6i2pP0XsBa2lHcmjK/gDEZ7se5KfpqyivQmR
	ePOsyEu2sbztAVmBHynbu8Kr0GDgWVppeaJ60dijhvf7ttlB8yHiw2ame0mZQZm5xUWiHi72MKV5K
	W5QDAj9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0FU-00000005Hna-2snU;
	Sat, 19 Dec 2026 19:37:44 +0000
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf0FS-00000005HnD-0h8h
	for kexec@lists.infradead.org;
	Sat, 19 Dec 2026 19:37:43 +0000
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2f45de3b78eso6637345ad.2
        for <kexec@lists.infradead.org>; Sat, 19 Dec 2026 11:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797709061; x=1798313861; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=;
        b=wiLvXXzRXZ5z/zAKcXe6lWg6MMh8/VDVB7jdP6l4nC/B1y4sqYvgHt+MxXS6+b/9OM
         KYb9dc5atUsdT6ZodQTnxjjxxLlNPhjRt45+EPtYswLyOH8pxUjT4PCWblAny0s2r0k6
         9niWwZZl5gktyVFoYZkivlbytDzzENmFuawel++NfCpF/bslW9IFghpuUQNrLsL2qepB
         AqFUH6nnT82JZsuaPm8lrpznaxJ69WAiDbXC2/Kzaj1s3XOtNMNnjL72kd1Wdxp9+VkP
         CfZh+lpDF9JvfbvM8DBPnnjeuZy4TAYNs2Z1DwJe54e9cGb0N1fR8tVlRcKZYsyhihlM
         COMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709061; x=1798313861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v24JwFPtfoYa1667VatWlb+2ZtIpTqNu15CbapRkKyc=;
        b=uDpjyp9I+ry0+yIPpD1rgXvGMilXNWai5JH80jOleGmMCWlc35g2+ZB8dDYyJRb5Vj
         6BbU1sekwhswiBuLz5gP0JGkC4DfIjck/b0LNv50KnG+3bi+PN6IRiN0xIrO7fPcLU2j
         F+4RvnJptXwxAFbbj2/JzjXeezZyzsjLJtBHdO7+hn9K9Hec6IuNAyGdRayxo2ykU5jb
         X8mjMf7h/5m4ZZeLV+UwO40vjHmo9QkTCqe9XO5w2b2ujHmsJ5I3mt99/+IkmbX2n8+J
         bPVhvfyE00LMcYt9PfYyffRNIKeOSwysKE1HdbV5+nqnuP4sVW5mAeD/u68Zwg41FxAE
         ohig==
X-Gm-Message-State: AB4q+uEDP4Vts/QABGtLJEn8wOPRBxJ2wgk/d0FtTGJOK0fw4cjBSdDn
	u4tA4x8SCLebxkbvIE8RmFppZUI5HXzB5+jRFXK+pO3dxK0IPn6W2F1LTT60OM0Zug45Sw==
X-Gm-Gg: AZFdTZc2PUCO/MuPfmKnCM21mqY08FdJrq/BXW1cT2bDIA1mEwLS/TgKluB31FeGdmJ
	Q9ob1VN/EgBwT2CSJT/5Gc8C06JtKLbDjAYHjSxyxdP5hCkBxyLBdmpSFPn3M2+vbkrdQUNwyUI
	VWPOlm6IehFCrRQjKPG+XOzddJ87At4Ub0XaRmff820lVWIwlnMPRJOTLmTw9939u2a45SgUPZ9
	n8KB9QC9aiIirOoeqKmhAXcyJzzZJgctFCKpys6S7UzKXNzfT+fsDgpl+F4o0ReVBGsVGgLlUK+
	Cl9l3saQBH0SjE7Op0MFwjOiSn+V3+o2Dr00/rjauq5IWicrxHCNwQDRuY4bjHDBXj+d83ohA0D
	WkKCM6OuGS0eGwWzaf5AEmWAclnwsBEG8KA7yFDzIR12urDaC8g17BsOrmBtTnF9L0+kvEp1EIu
	ARAwRzGULuZcQ7YQpFZXZfRpnJDuowKRLaPbmNbR5Sql05vwDFU4h0VqUWms+Vdc8ydRYw4lf3N
	N6qb3mvKjjeaV7NnQBva+4VEl85NHWdrBSMTT5DX5YMbWOrfm4mz+llElBfcUksDeF6R/KIvy2U
	L+EmPPwkL9XJ3GtVCffLfECmKR2hhqvQuyFdGLDUH1vr5UgyTg==
X-Received: by 2002:a17:902:6a86:b0:2f5:9ff9:5c40 with SMTP id d9443c01a7336-2f59ff95da7mr14233165ad.1.1797709060801;
        Sat, 19 Dec 2026 11:37:40 -0800 (PST)
Received: from pohao-GE62-6QD ([211.76.56.141])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm15144725ad.32.2026.12.19.11.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:37:40 -0800 (PST)
From: Phineas Su <pohaotw@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Phineas Su <pohaotw@gmail.com>
Subject: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation failures
Date: Sun, 20 Dec 2026 03:37:34 +0800
Message-ID: <20261219193734.15999-1-pohaotw@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_113742_245830_731FA150 
X-CRM114-Status: GOOD (  10.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y, KHO is enabled by default
and kho_reserve_bootmem() reserves the lowmem, global and per-node
bootmem areas on every boot.

If any of these reservations fails, KHO is disabled and boot continues
normally; the err_disable_kho path reports that with pr_warn(). The
individual failure messages before it, however, use pr_err(), so the
fallback of an optional feature shows up as a kernel error (e.g. in
"journalctl -p err") on every boot of an affected machine.

This was seen on a 16 GiB laptop running a distribution kernel, where
crashkernel= reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
reservation fails (messages from a v7.0-based kernel, before "scratch"
was renamed to "bootmem"):

  KHO: Failed to reserve lowmem scratch buffer
  KHO: Failed to reserve scratch area, disabling kexec handover

Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
that their severity matches the fallback message.

This problem was found, and the change drafted, with the help of an AI
coding assistant (Google Antigravity) while auditing the boot log of the
affected machine.

Signed-off-by: Phineas Su <pohaotw@gmail.com>
---

Notes:
    Testing: Built and boot-tested on MSI GE62 6QD (liveupdate/next
    13278f869c76, 7.4.0-rc4-test-kho+) with kho_bootmem=4G,256M,256M to
    trigger the lowmem reservation failure path. Confirmed "journalctl -k
    -b 0 -p err" reports zero KHO errors, while "-p warning..warning" logs
    both "KHO: Failed to reserve lowmem bootmem" and "KHO: Failed to
    reserve bootmem, disabling kexec handover" at KERN_WARNING and KHO
    cleanly falls back to disabled.

 kernel/liveupdate/kho_core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 15fb892a4..8408986d2 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -899,7 +899,7 @@ static void __init kho_reserve_bootmem(void)
 	size = max_nr_bootmem * sizeof(*kho_bootmem);
 	kho_bootmem = memblock_alloc(size, PAGE_SIZE);
 	if (!kho_bootmem) {
-		pr_err("Failed to reserve bootmem array\n");
+		pr_warn("Failed to reserve bootmem array\n");
 		goto err_disable_kho;
 	}
 
@@ -909,14 +909,14 @@ static void __init kho_reserve_bootmem(void)
 	 */
 	if (kho_reserve_bootmem_area(bootmem_size_lowmem, ARCH_LOW_ADDRESS_LIMIT,
 				     NUMA_NO_NODE)) {
-		pr_err("Failed to reserve lowmem bootmem\n");
+		pr_warn("Failed to reserve lowmem bootmem\n");
 		goto err_free_bootmem_desc;
 	}
 
 	/* reserve large contiguous area for allocations without nid */
 	if (kho_reserve_bootmem_area(bootmem_size_global,
 				     MEMBLOCK_ALLOC_ACCESSIBLE, NUMA_NO_NODE)) {
-		pr_err("Failed to reserve global bootmem\n");
+		pr_warn("Failed to reserve global bootmem\n");
 		goto err_free_bootmem_areas;
 	}
 
@@ -927,7 +927,7 @@ static void __init kho_reserve_bootmem(void)
 	for_each_node_state(nid, N_MEMORY) {
 		if (kho_reserve_bootmem_area(bootmem_size_node[nid],
 					     MEMBLOCK_ALLOC_ACCESSIBLE, nid)) {
-			pr_err("Failed to reserve nid %d bootmem\n", nid);
+			pr_warn("Failed to reserve nid %d bootmem\n", nid);
 			goto err_free_bootmem_areas;
 		}
 	}

base-commit: 13278f869c76f01ab1a6f6c694f718d9f487bd68
-- 
2.53.0


