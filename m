Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BB8606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eg3b8kBM;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gFPNWNE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=eg3b8kBMEtHDRu
	PlQvKEublpdyVJ4Zr+QxTrzpM0eRowa7EAOtOqJkbdlNlWJncGYZ68A1hewN4VGjsMgdXaCCkvbZV
	ddHPwQN7WKVfxOyHKHRSEPr/ZWKUF6hS8kj76718Xlp/hYOzCMmDk97ZUHCsClju07RD6AyfT7JlT
	0XRTBQCkzmX7MPEcEZATP6JnIrbGMLwrSbBLitpTqQJKvfGZq0idW1M/S7Dvz8nBTqu/QC6CkyW+V
	zQf3TiXAS3lNrg+spu2G9TVghkiq4PO8XzKzdmE9uobzzXrXMG1rBXHsZZGSpeUPspQtyVEA8HvKV
	lS9QC5IM/T/aQCF6jGdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvy-0000000CV9H-4BqP;
	Wed, 09 Dec 2026 15:50:23 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJvv-0000000CV61-1Sv0
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 15:50:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796831418;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=gFPNWNE3hIB0ksp3RqdtrzaUjM8s6qfc8sfQ9XTOjjKQd3mVSb/v670ABLfHvppHPkaeGh
	iIqlCG/hPYk6fyTNR+lgIaqxDF31ScL2k1g58Xuuu5j50YZBFVw5izqlSxF91PAeEj4OM2
	2fO99fzdas2ipPiIoj9fOhSYUViQLP4=
X-MC-Rep: binary re single
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-106-oiu04urNP5OCsQoWgBW8Xw-1; Wed, 9 Dec 2026 15:50:16 +0000
X-MC-Unique: oiu04urNP5OCsQoWgBW8Xw-1
X-Mimecast-MFC-AGG-ID: oiu04urNP5OCsQoWgBW8Xw_1796831415
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04053e460so9346315ad.2
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 07:50:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831415; x=1797436215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=sy7l9e9TK5e3iWOCM5pXrSKnFfBY8rb7xQOqM7jEhqVgowdls2JtjQWUdDjaBTPPSf
         0s/zPWtTw7MA7CGOfgiVdUcY8yM67+DJJKnl1xxRfsQ56kVFgiTafw89WXNlZIm51stc
         gRYp1ytDDEOye3Bai0cPNM+C7u9hLbe+hAdhs6Kc+Kj8j5l8sX5MAc/wyE3b2QX7KquF
         Ij7mavUWN8mkJIYvHHuUWHV60sUCZhqsagOZ7iCC9kGQT0iQ4xEr9xjxQ7AEEsK54oCo
         RGtzgvvduq94E3tnley28/Qf/UM3frTqZMbwK0N6xnNQxY7nsaQsb5moXGP4viVDSH0o
         mQVw==
X-Forwarded-Encrypted: i=1; AL+hErHyUN9OSs3EEBGQpCyvOvGJeMZQa+pbYX5tYdYwmc2lEugHqGyM4gkxKUahojRNElzKXVU33Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFnTKIMIUN5PBmNa1hlnvr9xzvTpSsQu4H44B6ouKqCtdkqYF8E
	OHdHB1S3pyiWGk9meZ4bwLQo65c+HRyyyFdcQ3/Ut/C1e1xm70OhfR3/UVA5Wj3wten35jgwgJF
	IRFOD4qh743eY4Wa7vUAGanOZ8m6SiXg4cfN2TObCDygCcymV4Jb6M/ZbM86l4Q==
X-Gm-Gg: AZFdTZeXdSOiN6lX13IKQ2RL/lRqtcLOZ2dfB0sKjSGBsgjVQyUe78/yuk6mBV3imiI
	H7MpgwB7OuocjKVVDxvWTPoHGWHeYJUdjBB3T8ykmLwR9eewkK7UHGUXNGHGHRkcHWjYHHkRjr2
	NJKi1YCHaVGG4wmJS7lJO+z3oTDpvSU7nDAoMHgslA6BzdYHn1WTTG1afM0apUpFBQIXX9Hp0f2
	L5PSzjxRaVttjL3W6GtKlhsxKV4u0LbDs74UU/DOeR5Z+CGmcDTZc1lzUCNJoOy31ppIy84GiM5
	tyyKPJyTuS29eDv4OeixiT73D7107VTpPBKcAZRS6IdqmI9UpoY/hjXOYQDSutm+8KfRAMKbnGg
	ylsKJRRoQRDvdaYvKEbOVAy7AKucICClvyb0gMv/rAP8zZBEtrX2XyVXH9fmHV8aK8aEV7RqG2A
	==
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744465ad.41.1796831415152;
        Wed, 09 Dec 2026 07:50:15 -0800 (PST)
X-Received: by 2002:a17:903:3c2f:b0:2e9:740c:36c with SMTP id d9443c01a7336-2f42c58ce8fmr30744185ad.41.1796831414717;
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc5:ceb6:4d13:1e36:63b4:36c0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm19274065ad.18.2026.12.09.07.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:50:14 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Wed, 09 Dec 2026 21:19:48 +0530
Subject: [PATCH 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-zboot-loader-v1-2-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
In-Reply-To: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kexec@lists.infradead.org, Mukesh Pilaniya <mpilaniy@redhat.com>
X-Mailer: b4 0.15.2
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: auhRMT3LAltsf_4t9mi4H1Rl4HXD20GFHj-RzyYu6Zs_1796831415
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_075019_491143_FD012E4F 
X-CRM114-Status: GOOD (  10.48  )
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


