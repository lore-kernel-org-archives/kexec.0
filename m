Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52720606A327
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 04:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mzyW93Yb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Knt0tLhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=; b=mzyW93YboQzAY+xKGDs9Nuv3WZ
	AzP2UySqhdu/ivhqrPw2liJoxxhwSNlUEW7KqN8bbYTxyx2X/jZ0I1t62SxV4y7VtGPRyY9I/XczG
	eHtGGmAIl5Mr/LPJSgyovK6kcCIS9p48QcnuBVcborg89S3G0Zx7SYTX9fG7X99/KehQNqCjdbLfT
	I2hrh3df0V5RQTQRXoRylf6KDgDgMOu8mNLVoUhhE6wC4P9uhvEzCNPMrsOBNsNivvXK9LLDljlT0
	HXSCllMNAqmb0Q/EV39/JH2QU5dNfyHaPB8yJ84E1UmSOrZqcOfjv8ONiiq1sEkSX0/g0YrxTYHtr
	UN4Xfqng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsAm-0000000HG11-2aJL;
	Fri, 11 Dec 2026 04:23:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsAl-0000000HG0h-0d44
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 04:23:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B49C342E6E;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D6A1F0092B;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963034;
	bh=5W1Pkj7FUcsbsdNJ6abmlAn3SLBWEL8lYGiOySpWFMw=;
	h=From:To:Subject:Date;
	b=Knt0tLhYQcqtQoHVDWjBFIsOH97DqW0nt/ph4mO/TvZtYazIYrnz2TpMf0Rk20pkS
	 SWZf+IkQ+Ie5D0S3qWjeDQO7rklD3IWsy8XBHTa13kbLB8bqop1dwcpcaqr98estyj
	 QCI0oARvwcKppUYT74wb+EUSYTNwFJilABZ8wnfJTklAZghbvhB+RqBwPfrvGQQJ8S
	 G+lE0QxxhBD/QrbJVnNARMRrfAWOknfQgUTGMK8SpQkjLMgIlN7YRuIeXboR1p9HCS
	 Ixof27B0DQHGH88WwGuXNBsqCKkLw/mvK/LW/Fn6YJOfJ5dD0eZ+jRKFvQON6Bwe+5
	 2IIuhqQbvBi0A==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	tatashin@kernel.org,
	liveupdate@lists.linux.dev
Subject: [PATCH] MAINTAINERS: update mailing list for live update
Date: Thu, 10 Dec 2026 23:23:51 -0500
Message-ID: <20261211042352.276765-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Live Update has a new mailing list at liveupdate@lists.linux.dev.

Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
UPDATE.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 34e5276802c7..c2a9b165a4cd 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14791,7 +14791,7 @@ M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -15537,7 +15537,7 @@ LIVE UPDATE
 M:	Pasha Tatashin <tatashin@kernel.org>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
@@ -21647,7 +21647,7 @@ M:	David Matlack <dmatlack@google.com>
 R:	Pasha Tatashin <tatashin@kernel.org>
 R:	Mike Rapoport <rppt@kernel.org>
 R:	Pratyush Yadav <pratyush@kernel.org>
-L:	kexec@lists.infradead.org
+L:	liveupdate@lists.linux.dev
 L:	linux-pci@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
-- 
2.56.1.987.g2ec0ab4260-goog


