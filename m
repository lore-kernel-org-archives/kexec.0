Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D374F606A325
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 19:57:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRNf+OS9;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=lRdqz38+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=; b=MRNf+OS9FdZ/QKK58LHYecuC71
	Luf4WTW4zPbFzFUK9XmhmucCzO61Xs0XE0S26Wp4dKT/M0J8i+R/qUb1M0jeBJqg6eGC/catYWmHe
	RcXo0sFMouMfWYYFjrAuvna7N3dW197vBca6yrXCHvwCkaJmWRn93GH6nTwV/as0cn6cm328NcR8z
	0oR7Ct7CQmrNzHwEp7ualqmm2t14DQb+rSA+q5J+qvvhkYYFQXzUGbAdEM+SO1wfkC0Y29YX4w6DT
	LEuyyjtTHw3xsUxdzB9X46kUDu/QknILRvM65LIU5boaqomAZagP6UKu4lSsUVYvJTTxrtP9J7JAL
	SD6Y6p4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7VY-00000005lAI-1Qgr;
	Mon, 30 Nov 2026 19:57:52 +0000
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7VV-00000005l9k-0X9M
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 19:57:51 +0000
Received: by mail-yx1-xb130.google.com with SMTP id 956f58d0204a3-67990a45e02so11309278d50.3
        for <kexec@lists.infradead.org>; Mon, 30 Nov 2026 11:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796068666; x=1796673466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=lRdqz38+0y/rz1p2NgE9NpcLjBKt6StTr1LaSHAYxyXfOZVCYqJEJh7kiiv8RQEovR
         41qUPH9z5gbEt8P4IN763BklDKuDpV+gLZyftRWdwVG27JxnwGn9nabbN/RVEO9xHJnh
         TS4z8lwJQwwIPP6Z1ruA1mBrgATfJiB/BK7G6gGVjp7YJcLkXJHwCJDSXFBxlnIOITg7
         jAHTjGQb9ZDaR9fNq9kC9It3rTWrf7lI9hROf6W4BYO4d9eb3o3z6B19Ml0n7OJS73MF
         N5mbl9kKeskAC4T0ULU+lJ0/rRoNZpKr9XfwqOZ+lesRLbuEiBkQYfbleHKUjQkgNXgd
         yUFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068666; x=1796673466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=y4QunRy1TwJTmWfIuiEx/oOJ7X8phGvCJFXzyvgZnukTkom12Ml+d8QvC6kQr9EJms
         t+darfIZZh5FYgleD0lW3tM5Io9SUDeVJGbpQdyRvHSNkGIwBC/67+AAkguVYcxAq+QD
         yckZzrH9iMRcVLShf5QE2LYxRHELXCYFmYWm5qbaVe5tC/gwW8GMVcvYuFbze8r/qUPq
         jXF+Pi8OW5zLMlA2mFgLLuz2kjFfJrEagZvWhsfrOusJx3BkZHh4Xq3YMQ1Ts7b96eBD
         KBMvj1WZ1123c2z2QukO+Qi8gFnLgRgKwAA91X/X4/NiIHY82uy1eaGz0pJygE1kYxhl
         pa7w==
X-Forwarded-Encrypted: i=1; AL+hErEdx3tBaEt+k8lqDUcCA2TQlDqufaIWR5+OMS2BnBBYZknnTnMi+/H5ct23CcsFIuITRmBOaA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/XmgwlG79LGnQ/5r5gxij4iVP9Najj9HIoxQzA0jKV8X5f+iq1
	OL4GEehn3aodD2837+iWF7RtENH7tnjSzo0ejvmT5nndcC3cvsQ+5juAWSn78aui5UQ=
X-Gm-Gg: AZFdTZfWxs6M71WVgeAIXypLTuUM5C1ZfWHDFFYIGdi8EyIQ0XdrDTeXRXm3GPYastQ
	a0CLE9GVkNBnSOBp2hjI5fbr1Xaa2Z8QkKYX/TpOExF8EgdTK1I8jRl7fyI7zxXh+envdvfG55F
	N5IrgMA5+xOYSccSV3+OgGUQrQJc5G8p56UGKl1YlQXjO2p24V4+/6tisWAcVM7FpXXfSHzh0bi
	4hNhqtfwoPBAX9wlbHv8pG6YSpZDZibW8hz2t0t9r37ZPpntsX4nZpt8mzQCtQZpwrSb5MlHgze
	xP5XrrrY97rGeIVTeu/W0tJX860gc4WQzzy0h3sccUlbuRPzOgyGK0a15BFJIZHNmNxuI2EECZR
	sONq+/NrWDpQflZkaFIw1qZfyOJzPxufCMTDpweOlvI+tOE/exFySUToCwb6JOpr8wM8nmmdD/h
	DOj9HI5LiOHYRfV8+WM6/FgSXM3+TkHlZzwr/rEkfh/Yvqv8qZbivOJdtU/M6AR1Vpm+d/CSWCJ
	HcNTFdBXFrxBUTvXmMO7ooZH2ETCf+b/unwphg7P0gzAhgVndW+vAoOMRYJxeL2hlTm7XcQRoZF
	480Q3GLJJFJTeemlBMAATp1jG3CuuClScTs5ePjy5nEbIjBgHzMpnqIvr860rV7EmjZQqvwdIEP
	yHsvz33DQVzSFwiI6RDQBsJRl/GcoKBGHJs9op2MG2B2chKun2xPl
X-Received: by 2002:a05:690e:134a:b0:67e:64ae:90be with SMTP id 956f58d0204a3-67e64ae970dmr7566059d50.66.1796068666018;
        Mon, 30 Nov 2026 11:57:46 -0800 (PST)
Received: from soleen.c.googlers.com.com (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm15766501d50.2.2026.11.30.11.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:57:45 -0800 (PST)
From: Pasha Tatashin <pasha.tatashin@soleen.com>
To: rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pasha.tatashin@soleen.com,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 14:57:43 -0500
Message-ID: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_115749_195847_41B71F06 
X-CRM114-Status: UNSURE (   8.13  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
UPDATE.

This came out of a discussion at the Live Update upstream meeting to
help sync the Live Update roadmap.

Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
---
 MAINTAINERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..61d85c2a7831 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14418,6 +14418,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/kdump/
 F:	fs/proc/vmcore.c
@@ -14764,6 +14765,7 @@ M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	include/linux/kexec.h
 F:	include/uapi/linux/kexec.h
@@ -14777,6 +14779,7 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
@@ -15522,6 +15525,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
@@ -21553,6 +21557,7 @@ R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-pci@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/PCI/liveupdate.rst
 F:	drivers/pci/liveupdate.c
-- 
2.56.1.839.g22a8290db9-goog


