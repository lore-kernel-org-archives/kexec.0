Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 973AE606A336
	for <kexec@archiver.kernel.org>; Wed, 23 Dec 2026 20:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4yiF1hqe;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XtAp1gNx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Jlnq3MNm1sXb432lb4mVRVVz0Je6p56mS73mmA7cWag=; b=4yiF1hqesr7y0aBQKsKwz+8BLY
	OoOaM4b6b3MMR5xVMBBXxH15bmGDWJY2tPhGRsDkSjY71sODSjO2GuwTeGmIwkMNGfjQCxHxXt/2R
	60AOu3vGGPPq2neC2o0t05B3I9r6n9AAFj5SOMEmzDThW7Vo/bJkM8ofxTbBPN5BirBJcq37ajnWV
	Hmytd/MLVq0VBTfF9k7GHjGHjx1zRZ7/y2ciIM2kWRfiqyaGL2S22tKJPhzDrMX/ttg33WjKqWOII
	rmAy3AgYp/F0gajIQEse3mnVvIlOWj3eoG8h7Rivq8PipDdndJzAjD4z+bColMU9yP97tgBGz01fp
	zSlAYOSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSzu-0000000E5xE-1VGE;
	Wed, 23 Dec 2026 20:31:42 +0000
Received: from smtpcmd14161.aruba.it ([62.149.156.161])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSzg-0000000E5vY-0svL
	for kexec@lists.infradead.org;
	Wed, 23 Dec 2026 20:31:33 +0000
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id gSzSxRse1FSE1gSzSxPa2n; Wed, 23 Dec 2026 21:31:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798057874; bh=IX4osRRUMOmdP2/PzZ1EJC/nkq+1uOK8ISwoS6xjNTc=;
	h=From:To:Subject:Date:MIME-Version;
	b=XtAp1gNxfidINVpwl699pOqUugvkuSmHdoYxX6R7v3wmz4xyY+bHTPNmBPjhdniW9
	 C/JCneKlMKR0rWSKpxA8W1JX8HwHO0rJVDds+N7AVdC2vKJNAP37ytscgu24tQlhE3
	 +mxC/LI52i2X8GRIaH9Y0ZmkN6i6XetRoU0jVyUfwEaYExF5Fu1QdrEhwkp+YuE47+
	 CqoJ2Wb5o4RZFXC2VMNMsHdgRXPHVdfirgUGu5s7/UOnMbzolwGteqS0oYMY+isnYy
	 S8hziuvy1Juo8+fX2llUDuRg6wrW9uPcRtsMwE1s1bddE23l8aEvqY3lk54xkdXaUM
	 QCN9PU2i5Z1vQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: kexec@lists.infradead.org
Subject: [PATCH makedumpfile] makedumpfile: avoid PAGESIZE conflict with musl
Date: Wed, 23 Dec 2026 21:31:14 +0100
Message-ID: <20261223203114.3772017-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfNsH4hYihsM7yfWI9E1lA1G83BXWvzwnnMhaPdkf/IsuifU5V4IkRTQYV6IBBWioMJNA5UMORldRmEbR1H73OV1ZqosdTMI571VwSfxihiiMW5ZJB/UW
 5PYKA/0TVBhxOlEbpno+gfmGJ1sT264Rf6buJbQiHzKAhz1qZKyrjFCu1039XsE3b835jO2nd+NvdkckeeX2/+PXcd2YEjqDNcYBgj0oh4xnAxX1fuChsPdy
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123131_955393_E20FC1E6 
X-CRM114-Status: UNSURE (   6.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On musl, limits.h can define PAGESIZE as an integer constant. If
makedumpfile.c includes limits.h after makedumpfile.h, PAGESIZE()
then tries to call that constant as a function. Whether this happens
depends on which headers zlib.h includes.

Include limits.h first and discard the libc definition before defining
PAGESIZE() for the kernel dump.

Fixes: 8e124174b623 ("[PATCH v4] Fix max_mapnr issue on system has over 44-bit addressing.")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 makedumpfile.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/makedumpfile.h b/makedumpfile.h
index 555b236..b5c244c 100644
--- a/makedumpfile.h
+++ b/makedumpfile.h
@@ -16,6 +16,7 @@
 #ifndef _MAKEDUMPFILE_H
 #define _MAKEDUMPFILE_H
 
+#include <limits.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <fcntl.h>
@@ -169,6 +170,7 @@ test_bit(int nr, unsigned long addr)
 #define PTOB(X)			(((unsigned long long)(X)) << PAGESHIFT())
 #define BTOP(X)			(((unsigned long long)(X)) >> PAGESHIFT())
 
+#undef PAGESIZE
 #define PAGESIZE()		(info->page_size)
 #define PAGESHIFT()		(info->page_shift)
 #define PAGEOFFSET(X)		(((unsigned long long)(X)) & (PAGESIZE() - 1))
-- 
2.47.3


