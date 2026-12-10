Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24763606A327
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 13:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ht2mPZ+z;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e42/t1Eb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=Ht2mPZ+zAVXP56
	XnDN3BbK4nkhBXQ7GSChuzIjhnII/K1zlZwhNEqkDydUXBqFKjIxdzpbQBDIgOckXpAp/jJivd8wE
	v2LYTp1cHilaORtSG8hiykGzLz60MWoM43yNQvChLpxk1a1F9qkQUee6dN/a1vFEqPcfsZXwlQSXx
	XuSjL4gfVX4L38UaNZYuEq27uWF91LjEW8uQuyKdiwvY5iPeg5aghbMtI3WLCMOtj9vmPHOk0aGRD
	JfRx97c6ety5N5mk1p+5Pt/HNX64e3XKLNdRq7LgZV1bF23NWmq0rdqk9CL9g7AmHggytFk2Rn7Bh
	ZgHV++ERF4SCipH3NH3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdl6-0000000F8e8-3Lpk;
	Thu, 10 Dec 2026 13:00:28 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdl0-0000000F8YM-0r7R
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 13:00:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907621;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=e42/t1EbpHjfkwJ2TSBxm4pKyCOI7PiuPRsicdXaMRPJkFyxmIV9LdtyS5t9kXDp1kp3lG
	rLH7r5LISXJNkUtCpvRD1Nk0Bn62MF9X14G87mejCxZOmBKTERLPbzkBVAcptUiBF3BdrK
	82VqtTpgoHgkyXnyHG4fXYx+9yX0YMs=
X-MC-Rep: binary re single
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-141-i2wcBzpaN9CWb8WcaC664g-1; Thu, 10 Dec 2026 13:00:19 +0000
X-MC-Unique: i2wcBzpaN9CWb8WcaC664g-1
X-Mimecast-MFC-AGG-ID: i2wcBzpaN9CWb8WcaC664g_1796907618
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so7498075ad.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 05:00:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907618; x=1797512418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=Rv0Xg/urAI/WJK2vq55IG918i2dRoXwnxOZsKbFvPmSqDC2faGhskNYv4rkaonAimE
         3GTkB4PY3I40rBwzB0V8hfx+Ceq9+qTBm9oqktpWNco7e4d7zTjVSBypq0AXtdTwOPMV
         Oln/Vp4E6RH7ko17iOsg5KOht4vLozExJfv4X1K7XCDorkfNSd/K+au9bWD0Zt6X8Mwu
         BW9KAldblExMDszAXPENbmHGSKFgZoHjSrPEYV5lrinHfwTE4J0cwHM32jsE/xM/Zl1V
         qbENcQcx9gyaGK55R+RVQUbmGlvl6rd5KtXp6BbZWBdFYDYAoQwiZSuzYI5q1CYzNJj9
         vlcw==
X-Forwarded-Encrypted: i=1; AL+hErE44YDJWm3ycx0CXFWzT3IvSTlIKi+ZvPKOeEKIfC03sA0XOhuUnKbhuzRyx7RH3Ap6famoZA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFRlrXC0xJ6Z5xRdq5V2B47ILxWTr/R3kR4rfF9Wo4nPsPftmp+
	7fSjM2BHZShcwvgRClQg7gzuscy86iRzfOYfX8p+snuQ0ole0vzm7B/ZDLSJPPXR0ON1bKcBzG9
	sANO9eHKioWKgnNjpXuHTAmad0YZPEYKLfUp6eEvuUOtdRSJ8W+03dcDYQsKXyw==
X-Gm-Gg: AZFdTZcVaourvBWh5kywcD0vYml2G8BrkN1DZ1rgp1IJGYHTuSDQS/FlOdGLpGlFcYU
	SG+w3x+hl4EZkS44o5MlO1vgcYbajuap3bMbBBKImrJRm7n7mFL9eZjwlOYau+Bjb5DuaTgvd7F
	9gzfB2lYVt7h4XbaqEJizA6HM+TdekekhyuG+unBI4Mpws7kxG5xv1i+UOmLxP4XvgoQrxqv9CM
	ZarA62y04a7nKpuk5b8jDW7e5zylR6ERfP10/UZQ1r5VGLh1Ns8orGfcXFZ3eoazQFKqg5dbT8D
	I0nUyeDV37ertLBiVmN/mRUwl11loOGJKaxFJHn+HOFIUC1M0ZXtQU6wB25WKzFTEUEQ0MUTCsy
	F7AY5UhswxMp8Gw3Y5zY1arZ3NvccP1ktVmUe1+NRLfplZzczHXO1rZQ7/agEj+dNqDBue2KJRw
	==
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65440485ad.61.1796907617673;
        Thu, 10 Dec 2026 05:00:17 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:3e48:8ce9 with SMTP id d9443c01a7336-2f42c575b82mr65439895ad.61.1796907616932;
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f3b31sm39437345ad.60.2026.12.10.05.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:00:16 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 10 Dec 2026 18:29:45 +0530
Subject: [PATCH v2 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
In-Reply-To: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TPKj6jY0vx8l2hLTSsj481xQOrV7Kevyim7iRSWAFJ0_1796907618
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050022_313384_6E29A0F9 
X-CRM114-Status: GOOD (  10.95  )
X-Spam-Score: -2.8 (--)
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

Add the zboot loader to the arm64 kexec_file loader list, ahead of the
bare Image loader, so kexec_file_load() accepts and verifies a signed
zboot image.

Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
---
 arch/arm64/include/asm/kexec.h         | 3 +++
 arch/arm64/kernel/machine_kexec_file.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/arch/arm64/include/asm/kexec.h b/arch/arm64/include/asm/kexec.h
index 0be042ec22c1..5290bff41944 100644
--- a/arch/arm64/include/asm/kexec.h
+++ b/arch/arm64/include/asm/kexec.h
@@ -122,6 +122,9 @@ struct kimage_arch {
 
 #ifdef CONFIG_KEXEC_FILE
 extern const struct kexec_file_ops kexec_image_ops;
+#ifdef CONFIG_KEXEC_ZBOOT
+extern const struct kexec_file_ops kexec_zboot_ops;
+#endif
 
 int arch_kimage_file_post_load_cleanup(struct kimage *image);
 #define arch_kimage_file_post_load_cleanup arch_kimage_file_post_load_cleanup
diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..58a8a6e67dca 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -23,6 +23,9 @@
 #include <linux/vmalloc.h>
 
 const struct kexec_file_ops * const kexec_file_loaders[] = {
+#ifdef CONFIG_KEXEC_ZBOOT
+	&kexec_zboot_ops,
+#endif
 	&kexec_image_ops,
 	NULL
 };

-- 
Git-155)


