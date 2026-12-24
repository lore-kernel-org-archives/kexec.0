Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE9C606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 15:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msj56Fdq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdoSLofl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=; b=msj56Fdq8pyr/m1M609t554IFH
	KK05AztSy3l2IRxw9aZgfH7e0B+V0mvbz4lzAGKNLWIZfm9wdP4euE8ZxTl7Awirew/3epIHUO5b5
	2dVAiELli+ricUthT5EZZEfxNjDjEVghZgeMgdMw4dyBvOp4aKUz1vPZKYLg+v9w04PonOLzC93+1
	6r08LfAIExxsJCWuSQDw1NO2SBIp/PCivIkUbvjDN7Ktmc/h3+6I2stt3ubd8ERrKRbovQPB/pJll
	Q77GkgseuSjwib/nXmlDoglanGVL4CRJmg5g0km8qeWHbvRO87LgzoEtQwz0L//3qyDoEZNAORkce
	h3KX3XLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkYm-0000000FLST-0z2X;
	Thu, 24 Dec 2026 15:16:52 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkYj-0000000FLS8-36ge
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 15:16:50 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so1058470a91.0
        for <kexec@lists.infradead.org>; Thu, 24 Dec 2026 07:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125408; x=1798730208; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=;
        b=PdoSLoflTtLYX1bkdXnHiERCG0YBKAHdg09Qqqjj7ydBIc0JugI0VYiDDW8XjVT1EP
         tnJIytpaFFZXxJmx5OMUq0KkFtWuX33LI7+suTa79Y2LggjNY14l3hOwutud9uf9sViS
         GLpdqL1RmoQknT6sl+UStIYdUcvQIlPcGlgsba7m2Y0+A2TQeJ+2XDbWQoe6z1WYkRvh
         TRqZ0zISolob3+OPGF9156ZEtPCDbFSyTvTiCfQzgALRaLwSpq01tgMaqxQSsssG6gUP
         muXZvaLZv0h+kL+sqa2lIuOPuYzQpl3RgJtI2uN3Rus3bVJ0Wb4eKGz8zpBtHC9QsjLp
         UpDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125408; x=1798730208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuF4sey9OQ0Fwys9lUW0xyu8LnomjZAW51aytR5NmXY=;
        b=yafG6MyT/VgD2WjaWqNdUN+ad632yO/VkBGCY5EUswBypQr8F0khLyVjcHWYOqgAri
         6prSrYDlzSikfuHKehOHpoXq6vauAgbusTsa/oYheX3ebi7idNzNpA3cDawrK4HOLid4
         VOQB53bNmNAR4fNgDi+YmM1CVgiLgmReGSS0Kc6+qlLcjmOKAL4WxsQRf6LTHO4yphw7
         iiThgz71D3poHoEZmj4f5mT6llntrMEYGAg5imSxU2bivEJ81qmg9RKP0pCW115xhcNF
         cS7wuK9ZXO/ByPi+4iK75niWuiSMtGl1Q4U2/M9IvzZcmcMeN6TVSVqev0ZLeE/f0ZRg
         GheA==
X-Forwarded-Encrypted: i=1; AL+hErHScfWdsTHzyCK48EkkqjMO5XUex6e1eklJfJi6cfuLh6t0SRqZNrGF4thrQLQW951ZcbcQTg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEzpsUvzt6k3jD0/ghYjOTEAhT2s3g2bivCC1WoCszfBNtahjIW
	9M2XrJl5sXwJ9/97ftv2VSil/FaFVHrBzTq3fSvwahFsQ44W+jSQcolMSqknagPW
X-Gm-Gg: AZFdTZc8yJaWNNI1W5w0aF9urzt1p774tk6NJ0bOkeiQNi57B6wWb+EUKq8wHaN0RBR
	nHBtQnsdFgbM1ZaXqjHlP/2ODQbZ8DLdxCWz4iLsqxwWCRlkpEM2K0b1kVgWeHEwqmt+lsWJGAx
	kHaZTbuH7n+rBFbmtfDayUcXzBQZHS5b5RLbBcTl99JHo4JCrJk/WPKtvy+iG5s2OAjXN29EFL9
	Opp7BDl4X1m4pcE4CIlTUMN9iUs19dVKmfteVgKohPzE3pfcBsmFWOJIcdT4kGphtEnofPJZ8FA
	HU8c6ZPMQx9tlqizTy1gWtsMHRDRohipjaZ8x5CAo/zZMzk+fsADfg5uXvH/nQDeW1r8mCg7bOe
	Hn/TQYwxKHEEWInZwDFqnGrkbc/8yzwwMn9PgdVIYXktP8OUpXWoR3WZXe60WTUo/sUWqfK5BkH
	3w0FbloOcrYyuyJWpTbxgeWdvdGVY97JVTs0k7iEcDXIphttCs8XwU2SUk+SQv5u2yPKxf3vdZE
	1g0Ah9wSBPnU9uMmXfipe2Z4IAqmKP7CS59tkwpvwvnGUoQN2xFlRmrSai2wgEknZj4qy4UWPnI
	k6zc2KP3EMNG/yYFqg2+jZ9WlOzW/s81JsDSAIaWwuJoDO9TVqK+uM+ANhDPuOCzsoXaDYn/kuo
	yc0wYhQjRo//FvFlezTcnL9GgJrj9zxa6Y1vKfj1X4xjB2pqt
X-Received: by 2002:a17:90a:c88c:b0:3bb:8c11:c7d0 with SMTP id 98e67ed59e1d1-3bbbaed31ccmr7588133a91.3.1798125408339;
        Thu, 24 Dec 2026 07:16:48 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm13821724a12.17.2026.12.24.07.16.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:16:47 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to copy segments
Date: Thu, 24 Dec 2026 20:45:42 +0530
Message-ID: <20261224151636.33871-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_071649_805834_7B89F0EA 
X-CRM114-Status: GOOD (  12.89  )
X-Spam-Score: -1.9 (-)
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

copy_from_user() function returns the number of bytes it cannot copy.
 The compat syscall passes that value back to the userspace, so a bad segments
pointer gives a positive return value and it looks like success.

To fix this, we return -EFAULT like the code did before it was reworked, and like the
native syscall does.

Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 kernel/kexec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/kexec.c b/kernel/kexec.c
index 90756dc63..614af1ec9 100644
--- a/kernel/kexec.c
+++ b/kernel/kexec.c
@@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, entry,
 		return -ENOMEM;
 
 	for (i = 0; i < nr_segments; i++) {
-		result = copy_from_user(&in, &segments[i], sizeof(in));
-		if (result)
+		if (copy_from_user(&in, &segments[i], sizeof(in))) {
+			result = -EFAULT;
 			goto fail;
+		}
 
 		ksegments[i].buf   = compat_ptr(in.buf);
 		ksegments[i].bufsz = in.bufsz;

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.46.0


