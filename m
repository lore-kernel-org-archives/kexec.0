Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2369606A338
	for <kexec@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JEsDhesf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOCfDUB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=; b=JEsDhesfGmdeuh
	XeCApQCX0Sjn67kpDQ2be7crrF0agA5d5RfSZWAupk4/cL3FGUEAiAOdhktJC33DMIwsLkwAhzhNU
	26ZyYjq17V2xsI42dfve0yQbym5u9sjxv1QwABe9HFDyaWVJqLG6n/toMpyYyXhO5yCKSOYajxLWa
	M4zb64rp0E142orPpLLcYJ0m6cLRzbag6rHg2JqkxdMSW3N0T4cHk/sKtJ7v0i9vlzTBZ0k4SEjfH
	oySiCEnytzJYsPCcYbvA9VXiPFiXrhEXQcdmBgk4mkzUh+9vlXDgfKJm3dKyEdEyj6JwjxbUm0qSd
	pucdRr07vC0aKeiCmhNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD4B-00000006E9N-170v;
	Tue, 01 Dec 2026 01:53:59 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYD3M-00000006DUV-3nLm
	for kexec@lists.infradead.org;
	Tue, 01 Dec 2026 01:53:10 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so100884885e9.2
        for <kexec@lists.infradead.org>; Mon, 30 Nov 2026 17:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089987; x=1796694787; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=;
        b=dOCfDUB+MqraYhpJZgdZKIyUBRFkPAHGMG6ypFTXAZbuobTyWfJMRnjVzex1IMQ3YI
         a5gkFPFvdQk4awe/vB8x5wpzkgF9ucaBx5Q0YpzUOJcn25C3kyO581Xc9ZC2Osf/gZRC
         rhfpLLJ4Ac0r6BmDJ4TvSGFJg7VzOctqsmribu23rRKuyqkjrAoPYe+cT+1RkE0JfL2K
         4fAIiFh0hO+EbLvM34kvabjvdkrqRWu89GrShGVM5jCYXqHwtW5+OkqPaBXE8N1V4ZHM
         T0U5rhaxFrMYMHaWUlh8x1b5z2Ay3CJIOoumkfEDSbj7rJtOttxpyN5UXbAwqnsOBbKo
         8VxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089987; x=1796694787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQ8tpgkGXN/kDMbotfejBBbO7CeOMhsyV78vxfXuSMQ=;
        b=XBRw5GuAopXddMLcD/k1mUX535Fnr8FwVV9cdUb3JTn2vPZ6GOjEqpa+CE/sipCuf8
         arWF8M3I9LE+faRUjYWQ/YwUSMk1Wp4tYqUtLYhQkbCfH+r9Sh7+sW39Pad2ozJhFggr
         txjUKrTfjywgyo9U37zaRfjX+asyPnBiTy8dr7+pX1YsGmoVw7GOW0ZshC2Z2EvmyXEC
         bbXdy1nNWlA3Feg0mOR3OWNID/G1aSujGci7637qj49bX5Pl1TNi1rDBXpgTMp/TdcSM
         /WqE1xegbSM+MOh98h5KXUmMJByYQgpWl8HCcflxl4DYAvnPMBe12h96IaV81dIJwXCD
         fNNA==
X-Forwarded-Encrypted: i=1; AL+hErFXdaRy1M9/KRrGIlCIhvmeEAwRuig5mJyAtwMrIB2Ve6M2OoUQogvTwWrHP9bFAlWAZORP7w==@lists.infradead.org
X-Gm-Message-State: APuU4Z9iDmwqCcUeGrXfsGRpCTzBdDFnhT94TNv1t9ufnDkQzBvpc3NZ
	9QPm+5UT7lKwDuBR5VyWqJxAv67yWaP5tol4NK35TTrJHBgF8fjQ0vMx
X-Gm-Gg: AZFdTZdA7GgcJCoMalRqO2skrStBUYXB7H13K4UEE5+PFCjzRTEig/ApTOxqjwjyGKQ
	qayhegvAT8VKr/wpI9TSqGbngvVWK1Avez3ihvjEO0cvGPwTWQNADOQE8cMZs/FouD99vb5Icuo
	9tpnTzk+/2dRnYGlnP9etycjT+TWvfgojxDqgLK6c10qnz+k8koXvv64p4xdhFvcGEnF/lh5km1
	CECuaaNQBNxySATvSip713lBlGk3Kq6ry+RU9jJMZHz9lbwGm2Py8osAvR2YlG5KJH19TBeExRo
	FYkLTwMybRKV/C/WxiVU3mxREkwvmtV9fhajCpTWxon/IXI1tPs5Axgj2Bti6PnsyZMKtqA+vVz
	gELiB7yIVSetCcruJrVGTlEDCgNB3v+K1YLxO81mDo3GAC82QNa6PWHh9WECYgawdje2ejJS2pv
	jTvy9/CdRnrE+ZLeWcAj2NarnPg1i62mI66OExmIS/LvFQBRViQzdlxxWSrYDVMI2V3n/5iyeAC
	KG9beewnFng5HsffbUNOmWEE0dmkBoSeHAGbOwEWVPXtl3r+8uSSp7n7bzz4jUey1CIhx9fGzxS
	aHI7xWszYKA8oZXIuEHxccEmjeRhElZ6w0oaNQ==
X-Received: by 2002:a05:600c:45d4:b0:4bb:6994:abf0 with SMTP id 5b1f17b1804b1-4bb88817d91mr735997215e9.23.1796089987202;
        Mon, 30 Nov 2026 17:53:07 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:53:06 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Baoquan He <bhe@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	kexec@lists.infradead.org
Subject: [RFC PATCH v2 13/43] crash: Check crash_notes size against PAGE_SIZE_MIN
Date: Tue,  1 Dec 2026 01:51:45 +0000
Message-ID: <20261201015240.1017259-14-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_175308_984629_FEA3C1A1 
X-CRM114-Status: GOOD (  13.20  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

In crash_notes_memory_init(), check the size of the per-CPU crash notes
buffer against PAGE_SIZE_MIN. If it fits in the smallest possible page
it fits in whichever page size is chosen at boot.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Baoquan He <bhe@redhat.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 6f90d8bafde4f6460bc1e449ffd28bd649a85e4a)
---
 kernel/crash_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..c7eb72748fee 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -576,7 +576,7 @@ static int __init crash_notes_memory_init(void)
 	 * Break compile if size is bigger than PAGE_SIZE since crash_notes
 	 * definitely will be in 2 pages with that.
 	 */
-	BUILD_BUG_ON(size > PAGE_SIZE);
+	BUILD_BUG_ON(size > PAGE_SIZE_MIN);
 
 	crash_notes = __alloc_percpu(size, align);
 	if (!crash_notes) {

