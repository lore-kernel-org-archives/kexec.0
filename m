Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44E7606A32D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 09:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pRGhrqs3;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b2LuGY4k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=pRGhrqs3las+3h
	KQnJurBvQ3KUCCt0MOAPXbi6jX5NqROaB9RuJdXNB89wAPUsBdyjKe4zpgp/PFq9AxYxslpgxIcPC
	m296HNwuLw/Uiw7Zwp+yj5Glk04VWZ5HMTMqizenMQ9R5nZy4+FAQOq4dDXYNTFd13hGL6RYid1f+
	PZmALmphFD7EBGs4Z5eVWAOQubl0LONPfiGPouXk5my8roplDzJAqMRglP56Pdz17qawpzx3x594z
	iDQaQo7xKCgZ9lWAlkEEiEPS76ku2E5QaZPgbiRwZUNMz3GZzbaGQQRn8Ydv7YizvYNZeikNxqpPx
	W1gkRqeEkDfjMuKciVZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU0y-00000001kpr-25Hw;
	Fri, 18 Dec 2026 09:12:36 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU0i-00000001kid-3tiI
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 09:12:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=b2LuGY4kJw6+PkyuQPFN+6IFdE36tYK3yuP0H9TMQwOIS4axDVXHgevQ95y4jxnMH/aS97
	lpbp7oqYdaaFEk3Hmx8wkFEOOvhHbeG+5cqcMuegoKvVLfpiNGcglkUPVruwJbtYjHrsSZ
	wl9BUYxf2P2tWpu5seNjefwyyvMV7Ic=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-372-vsMjOXf5N52vUpgPp4iq7Q-1; Fri, 18 Dec 2026 09:12:18 +0000
X-MC-Unique: vsMjOXf5N52vUpgPp4iq7Q-1
X-Mimecast-MFC-AGG-ID: vsMjOXf5N52vUpgPp4iq7Q_1797585137
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2468389a91.2
        for <kexec@lists.infradead.org>; Fri, 18 Dec 2026 01:12:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585137; x=1798189937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=M6v2391GwaTzo5kvZhniVjMeW6iDGbCuZvtLINKt91Ru+ZXrwW6IAM6ztK+uOAbCpX
         18hsavd5nPLMa79qSFn9tUhcxgBkcFID7LnkJRM9svUpCfbpsf7sdTXh9txbePt76cgC
         Qei7UTCbqaprzWiIuV1m/EJ8QC2scklMoGefzDHAPv1uNcw0M9vdqfTqo3AKicLH2bnP
         fOdC+SMJFJCvUNjSHKX/fD1f8fIXJAyivAfmRdv9XNY+apJ6hpv77gi6RMsX7qZgytV0
         Z7JkMeOPlr89/YZqySbe54wkutwB3mIWpcDpuopQBKU6OaLlHrNNq1EMd80gQoTio7JI
         ki+A==
X-Forwarded-Encrypted: i=1; AL+hErFxz3JrBgUxgD75A/eEn1j81vmOwUem3W5HnkSdq5crSK5MWmldbe0sGMT22V6NYFvTdSyemA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHama3Ptki3oi3Igxb21s6s7trP5TfelHpqGlr5GGxcPOup//5d
	XLZeYuWuxEvN2TacGJ4ALJcatG4XXfZDzYf4KGs5XkUqBu6iKj3y5ufmSu0MjTrsmTi/Qq3K3tR
	d/c3YqYn3qMKeD6axGKdNoRNYD2qRA2+iTt/n1WgYJxflUhR6YCS+MxNb7vFG8w==
X-Gm-Gg: AZFdTZdjKPQfVqc/1M7TOG2pBePJphXcdru0DIsxRLtujJy2JsM5r8fAiHa9o/BY0F/
	FNJ0BFb/7U9cjLcAFsMu+bs2vrj3WG8fvXRTotWITCp2pwfuuk01UnZVnzie1fUFVWk60GZ74+v
	UiLOGOhOaAFslwbk/PzYr+fFgd9X4u6Jr/9CY8oPKRnDelI4nUtvNgDk8lACD+lBq1RA2fky4Oy
	ePYTufAA1QUJ6Jl2/NcfA3om0FbUrPn2v03Xb3rEw5Eh4FF8TMmoaBDPQ1xqKPUOI3DhS1CuSYW
	lNbKsXoSpwT33DPpwJnOhS7yff4bryTqP953aiezGUVK4Mio++U1wKHZogetuaBu+k5EjThoTKo
	cXHvKzUuUGOYOtFsFbu3jVMnmvUCiq9QRfSdSzY+wgxQj2SLFZLxHA/k9EAx22C6XFi2x
X-Received: by 2002:a17:90b:1d0d:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b96fe7d47emr4043677a91.36.1797585136363;
        Fri, 18 Dec 2026 01:12:16 -0800 (PST)
X-Received: by 2002:a17:90b:1d0d:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b96fe7d47emr4043558a91.36.1797585134867;
        Fri, 18 Dec 2026 01:12:14 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f16a:5ac:de56:d230:4043])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm10661122b3a.29.2026.12.18.01.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:14 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Fri, 18 Dec 2026 14:41:47 +0530
Subject: [PATCH v4 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-zboot-loader-v4-2-40c431cd185c@redhat.com>
References: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
In-Reply-To: <20261218-zboot-loader-v4-0-40c431cd185c@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>, 
 Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: j3y8-ynsWSNxxeIzvmhEsrI9igbPmINouUFew3rmoBQ_1797585137
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_011224_828019_84AEFDD9 
X-CRM114-Status: GOOD (  10.00  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


