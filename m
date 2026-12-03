Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA24C606A334
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 21:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RYwkKb4q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=myVeK6PN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=; b=RYwkKb4q4nikkcPhR2xlS7vWX5
	hmdqTjqFQP2WCE7CZ9ZxTQj0lr2/vPcPKVeNuqcSzWlkPkKUCcAMr2pxiTVt1vdRNraffHhTF/9n5
	+va6VRyk7FbFtsfDDW+p1mzAO1jdFVQ3rObRZEJ6XasgismJUO4G2/4qv8TdDWMnI2OeO+lV0qa6T
	gonJNnMGTCKXbgLoA8/FxrA6+n2ma7QrKHZ02k565KcmY+bb1g3Hpg4Qs7/3szVSFlOmOrCJqa9k1
	CG6Bhzl1JtwgSRtW4V4i8nuJyen/yqRMu6ZV6VsQBJBkQUBC4ogagO+fiw3wlXCi02eQfYd19wLZz
	3TD/sj0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEYj-0000000G1cl-13Ni;
	Thu, 03 Dec 2026 21:41:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEYh-0000000G1ce-47UX
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 21:41:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 355E9601F0;
	Thu,  3 Dec 2026 21:41:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B1EF1F000C2;
	Thu,  3 Dec 2026 21:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796334102;
	bh=ArTKasy8hu8IoqPdwSvovueiEnGCgXOZ04JqHeLl1lI=;
	h=From:To:Subject:Date;
	b=myVeK6PNauEAEqOs8+GPWxCxqsx9tEW92AB390QsHt6myNWfaqTHs93lSRDNUvlGH
	 3HeWgKr+k6iKfk1kN3c1ck2xvbtEJGchEZnRyfENEywpC+G2Uqlf4lcjJus1KZJQup
	 sDjMqGgmCOqXjEYggJ94c4noNFbzuytP+1Tq1V7UO/MCiKibMtPwqrarpl2ux5VLRq
	 kHwxIZZ3rMGOm1WmOqS9adJsotHGXZ/v6MzizKcQABRdhVuYU6eY4xeF/X3TW4NYme
	 0C7FakeUWHBkwTGnOfPlzH3uXI5Qhj9i4dwmbGwOnzvnF8ZVx6ZqpHO2rbRe7beZqA
	 S7PrPo0Qst5Og==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Thu,  3 Dec 2026 16:41:40 -0500
Message-ID: <20261203214140.906970-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sending larger patch series through Gmail SMTP has been running into
rate-limiting and delivery problems.

Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
to tatashin@kernel.org.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..e4630fdf73f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14413,7 +14413,7 @@ KDUMP
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
@@ -14760,7 +14760,7 @@ KEXEC
 M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
@@ -14771,7 +14771,7 @@ F:	kernel/kexec*
 
 KEXEC HANDOVER (KHO)
 M:	Mike Rapoport <rppt@kernel.org>
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
@@ -15516,7 +15516,7 @@ F:	scripts/livepatch/
 F:	tools/testing/selftests/livepatch/
 
 LIVE UPDATE
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
@@ -21158,7 +21158,7 @@ F:	include/trace/events/page_pool.h
 F:	net/core/page_pool.c
 
 PAGE TABLE CHECK
-M:	Pasha Tatashin <pasha.tatashin@soleen.com>
+M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Andrew Morton <akpm@linux-foundation.org>
 L:	linux-mm@kvack.org
 S:	Maintained
@@ -21547,7 +21547,7 @@ F:	Documentation/PCI/pci-error-recovery.rst
 
 PCI LIVE UPDATE
 M:	David Matlack <dmatlack@google.com>
-R:	Pasha Tatashin <pasha.tatashin@soleen.com>
+R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
-- 
2.56.1.915.g69d5ec7298-goog


