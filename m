Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C924606A333
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 19:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hTsEbMSc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMIpo9BZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=; b=hTsEbMScDqxSe4wryvChkWT6St
	yDkELmzTlVxdo0WrmB90pc4+LZ8TUonKoAJWtl17Mkc9LJbUnknPHqicTAPQ/8VUHPbb2BL8Q0fnI
	mjm7nwK3FFyOGCQAkWelr6TIzagwcUGC97gHvTXLGp0nryPmfUGnH3xb36ecIHsLm+9CR4uGNTHiT
	94naaM5czi9LM0syOiAf3wL7kno9fgg0lWkshZS0oC3jHyF+8L8nIIO6SIIIkpMwZP/Fi/Mb27qs8
	HBLScmJLFWFrDJrMBAiqhGu/3cy67tm1oYN6jrdAgW5xzxsQ5zk6snX8KcVrdFnj7+VoWOuva8eo1
	n/Y5g5Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5zb-0000000BPeI-2NbC;
	Tue, 22 Dec 2026 19:57:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg5zZ-0000000BPe9-1jtw
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 19:57:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F09060098;
	Tue, 22 Dec 2026 19:57:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5791F000D9;
	Tue, 22 Dec 2026 19:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969468;
	bh=f+tyCwCelFOHqUY70XjoFgN4UGLVZCJtTU/8yrJV3kI=;
	h=From:To:Subject:Date;
	b=ZMIpo9BZ3l+lkk9PR4daDlryKK6JzGjlSJrm2FVnZK+egUBeaWHbpsBm2ckEvUR3n
	 fhmA2ZDNEknZPP6wVyUGqmmDf+a7cSH6YVQIo2RgJVt79VtgH8FhrV0CegKH3a/+9c
	 b1bEYTB1FrqoiQnGjL02yKamUswzGZ00/nvwafCsIO+ljUymXi9NUUSP5JVbhoT449
	 bGT60eURWgsNj0ULNykSz6eFD9W6gr7/nxOYwhn/PXer9VmyeeV2wJN9QjxruvVxD9
	 rQdOlaHMYC+IslrusLhE0XrWWQ0KmIZi23565u102J7IzsQMkLo85MagayspPvhfCA
	 ZEQkr4/wNYKFA==
From: Pasha Tatashin <tatashin@kernel.org>
To: rppt@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	baoquan.he@linux.dev,
	tatashin@kernel.org
Subject: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Date: Tue, 22 Dec 2026 14:57:45 -0500
Message-ID: <20261222195745.1699770-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Kexec and kdump changes have been going through the dedicated liveupdate
tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
for several cycles now.

Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
conclude the handover. Thanks to Andrew for maintaining kexec and kdump
and helping with the transition.

Acked-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..bec10df2bb02 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
 F:	scripts/Makefile.kcsan
 
 KDUMP
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
@@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
 F:	tools/testing/selftests/filesystems/kernfs_test.c
 
 KEXEC
-M:	Andrew Morton <akpm@linux-foundation.org>
 M:	Baoquan He <baoquan.he@linux.dev>
 M:	Mike Rapoport <rppt@kernel.org>
 M:	Pasha Tatashin <tatashin@kernel.org>
-- 
2.98.0.rc2.307.g244b56dba8-goog


