Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BC1606A333
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 12:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kHMUzvC4;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YNJ7hekp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=; b=kHMUzvC4T9DSIw
	dGXs39czfnlukldPb0L/9QsO4mqeABXyWuZRS7L5Q5xTaEuosleIVDRU5lxU1F2leOJ8/IzezyrlR
	xeu5MQZ5CCDf9tCJyKpQUnFcc3QvC+RmiM92x9L3223e8gh7eDH/yJTkwSFRAIW0F3LYzf+ZwrfPi
	Kk6BkIDsV2tzPYOe1yzZYJr5CwIR0iLVHaMeQXg20ABpdKkkSuUKvdUtefNBWj5LpSE92f50VT0kL
	0g3ekpPVnAwt1zaEFvJbbboXFCALSRcmym++OexYH+7B/asPHidCz+jGo23OwkpkRyU2VYgoqWfL3
	vxbsmFUlICFfJRYo6YYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1d-0000000Gntj-2VQ2;
	Thu, 17 Dec 2026 12:56:01 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB1W-0000000GnqH-3LZE
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 12:55:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797512153;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
	b=YNJ7hekpGcSbu3btNOPg85uRKcqVHAw4cl4EC9vN2N9WlDonQzYmNPINm9tPi2hzmyWzTE
	F9F5uPkanAB3oXcetcKKduPkHR2F3kZ2QuC5MmZJCJiGmvDxB/fbzQNhr5bd0AFMrpbXcJ
	tFQfdPRK0Tkz95Pq6Kid56Kcqu4TEIE=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-620-VEs5_TwiMD6BVUAU4o-SIA-1; Thu, 17 Dec 2026 12:55:52 +0000
X-MC-Unique: VEs5_TwiMD6BVUAU4o-SIA-1
X-Mimecast-MFC-AGG-ID: VEs5_TwiMD6BVUAU4o-SIA_1797512151
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso455270a12.0
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 04:55:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512151; x=1798116951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQlHXWUBexmVbPqvyJD6JX35M48AemHf90t/arW4X7k=;
        b=K3JSFo71A9tVlkjFAAIvvZkcntqkNilvO58DZzjcgvuDSvY+vUlerUKOGYnZLIKs01
         bsXYcOItnTUbemRVc6NivFyCoQQH24mOWZigh2g7419tmGsbbc5v2QrbdcnPcdIEZave
         hP93mfezyqQBqVuLlkYHVKqENBGQrhG4n07lxpTDQ4wtOM8CexWBzifUEire2mYV2dhO
         DkXF0c2EJtldRJj4VfAEd3WkYfRqmCs+KK/QBOK1VNBxBYsoIq+i4rTsg0647OaqQ3ms
         4cjQNOYCtUo2tgqoWkNu0Rl5gtIl3cyorHQ7iLxeNch6J1Aw9kQxEZgV5nM4PNkxtWQo
         z1sw==
X-Forwarded-Encrypted: i=1; AL+hErEpJEr4a+CtrHzZFmHiV15F4y3SYvc5+Okjm0D0IT1n3P6QERnnt54rJepnpr8RvOrqmSclmQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uEau0fNxGihmCpdJlxouyJ/+ZGwnI6WVhN1iRVLbZMZqioJjjkY
	Ws2Ff7f+S1OWNfOJBNMVVg4R2pQHtw+CWDMuRG4tSxoxEAjo6ZYVbGg36nQ1Sd16007impJ/YVq
	xQoQqWgFJO2WqtTZm6sShKLELyTr+2eW07mBW/Nm8QfoTKgNkApHwzM9+j0z3Sg==
X-Gm-Gg: AZFdTZfKUl/88sa5M1Hmfrzs3uNfAsnOJwWBOgPf7zLJSb+GWzn/ueyM+dbZy8BTgao
	/UxoEFsBcQcBP0FhkGx7/F0anONvp0mb4vzmtL1RclW3ZyhxOnTSCMc3mO7oiTwjSNA3unesqlU
	1G004HcmxzcNbIvXi+2lU2bpF1Q/aBxUb3yrTOIRaVA47Ok0G44/coaM+jTvTe6Dhh6MH0bYSP/
	8QElaBzCMQp6s+hd7f4co43bl9n3N2oQKH/BAC/EEB7qICPVYPttqxO5BfUFevr1hW+xbaxFY97
	q32JrHV8KQtUSR0eyT+jdsMPPUCFlG+XZJ+nKwGUMLcgwRGXy2DHET+jvxLlra66c2lQoWp3m+M
	bzr7MiZx76ktciiVBoS6GJSCwBF6cEtU3npdwSepoPQ+Vzj7pd/+EmGg9iLEe2lCCtHxCwO7dg9
	Y=
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330181b3a.38.1797512150820;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8b:b0:8e1:d39d:b2b3 with SMTP id d2e1a72fcca58-8f210635b39mr1330154b3a.38.1797512150377;
        Thu, 17 Dec 2026 04:55:50 -0800 (PST)
Received: from [127.0.0.1] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm8270505b3a.53.2026.12.17.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:55:49 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Thu, 17 Dec 2026 18:25:23 +0530
Subject: [PATCH v3 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-zboot-loader-v3-2-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
In-Reply-To: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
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
X-Mimecast-MFC-PROC-ID: _tpISuIU_iDK-SJI6C5t2fs1-Dcw2QeoeU1r004JYtc_1797512151
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045556_555352_50D64E9F 
X-CRM114-Status: GOOD (  10.73  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


