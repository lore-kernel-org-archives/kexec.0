Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BA4606A320
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 10:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5Av+Hqx;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Lhg3TbBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:In-Reply-To:References:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=; b=x5Av+HqxGYd1QQ
	GZtrIaqcVtOs4LDMoEnYm8BPaf55KwXh4YgnNYqXD3PCc2JKIq+naRYN/25Bg+9wqNxJwuoFLqfh2
	9eLqNGf2UocFuCYjSqvyOgI9hGtaCUBPe4BNvMENkkolcMFUmQXJHdJ4r9AooGU/G9LJYJi9FedZk
	+iMXi21eC1hVqIs6W4TLIO0WWeAAiugTxOIhhhtrtskQ/SnIQC0a8dIQZzwk7kUqlLUoKdZoAoxDe
	G8fIJm3ncwOfAt2Q7zBffroitkAt2nXxIh3wKGmiEzXN0dFXF3JKIpo468RJ8YclM1STAT7kpDO+V
	SpP2DCq+jChzZZBlZ9yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNu-0000000HLD9-0Xoe;
	Sat, 26 Dec 2026 10:52:22 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPNp-0000000HLAA-2GOu
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 10:52:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798282336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
	b=Lhg3TbBGZVQfiMiRRTijgtT7ayEpPW6RAy8YJ06KwZa426vGEYCT3dHmLCLE4ehV2o4aiQ
	5PMfqR6WfyGD9CbCVf04kLqDBIBIS1lIIBAYKxs+gFmnaZqrHM0+4+YeiVr+rav33g8Vgn
	Vl2iB3tuPlGm9FSIff0yWofxqTxp3Ko=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-H-rFYvyjO46r3oh0o81sRA-1; Sat, 26 Dec 2026 10:52:15 +0000
X-MC-Unique: H-rFYvyjO46r3oh0o81sRA-1
X-Mimecast-MFC-AGG-ID: H-rFYvyjO46r3oh0o81sRA_1798282334
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so42037785ad.3
        for <kexec@lists.infradead.org>; Sat, 26 Dec 2026 02:52:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798282334; x=1798887134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34jqeK3rziF6h/MnPe/of7IiQzb62BiQ7OqjuymmUYk=;
        b=mssGob8ohNnGJKbmjZGL7c8ayFx8Z9hc5K/UZXK3twYoa47BPPLsX4lkUofhT2Sl+u
         dd3i0gZ+HamiBmssIY7rWuxKrmwfQJbuBleYrwQkq5o5lkRKp4TdivW8QJhol72QtG+U
         fitRI7f8CdV5y23M3NR1mdwe3+Thg0EBYe66uLUXZK44yOv48bX5cWYCpAwG5np8sLyF
         sQ0igaYxCGtvcXGgi4MmaJgNUgRrlh0wI1NlTGa4tn+tOWlomXl4EpKqof17f0G+Bu9+
         zb2HXJfTDnxN0oCsWfXE46GYOewCNPAzNJBRmISBngJAQMu0uH4N2pnNAtY2BgOKg3gf
         dSYw==
X-Forwarded-Encrypted: i=1; AL+hErEPeQZetfttY3ppSpPe7CUNf62ZlCqR8IR7+VqK2CdkQmkpjRRtXSzPm5scpH9UU14hfKSBFQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGCnjWhT30o/RJmqwYTnlp1LIXLOSpXIHm5UzIlJKBLqHLyGWn6
	x7jy+l2/CmUVuhxEqBhSGoEfv263zkDOwPQFN5jLpENpjZZd4grIELzfBoUVBKuc2TgunrJ7e07
	uHV9uFR0E/wvAiNGuGn0wz0j1gv9swN0Dd5n29incrPbm/qn/K0zSt3jeyS/5pQ==
X-Gm-Gg: AZFdTZe1gYM8pq6LyV9om9gU2Lm7Ag4yfANX049Nau/dAbz/1TyVomF7vq3KTOEPIFB
	TkdGQ7rk9i27PFFPbtt1qcWnyp/90IwzpcYCtBMJtHMNc8oIQ7npyIeGEkb6yLCvxl9q0VL0rMS
	7IsexdKs93HFv8Rv/BF/KEfu1D3QuqNXKbtMCOR7AO54BOlQqyrzuXcaxyvq4XJ0kMTeJEblQvN
	XuOmCSZDdKXCmzDeFEC9lldDXpeCcHJ4oYLpXC+nUJTd7EOKBA7KU2I5FGjFrWaLpXscovn8MUG
	wz52SEp/HwNTNacx7r2D+VDeB/o5IzVmQKsKNrsn1EF3ZAD3M+H1bySCFU7nZD9euRFi4G0CusF
	mZYz2/1Ku34yIVfQU1kbOhkdMZouWI+6bJKmqkHd5oKGjVg3bjPkgFZXUTxeYLTixFdSUmFOEMr
	be3sD7W5mj
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470645ad.27.1798282333882;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
X-Received: by 2002:a17:903:1a70:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f7722c9c00mr129470485ad.27.1798282333471;
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
Received: from [127.0.0.1] ([2401:4900:1cc4:f39e:e5a2:d573:bcfd:2142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm147058825ad.2.2026.12.26.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 02:52:13 -0800 (PST)
From: Mukesh Pilaniya <mpilaniy@redhat.com>
Date: Sat, 26 Dec 2026 16:21:40 +0530
Subject: [PATCH v5 2/3] arm64: kexec_file: register the EFI zboot loader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261226-zboot-loader-v5-2-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
In-Reply-To: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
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
X-Mimecast-MFC-PROC-ID: yBxzeyeL4nZszskOvxE2HwxSH8gbYzd54EO347yqizo_1798282334
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_025217_703860_60B93AF5 
X-CRM114-Status: GOOD (  10.53  )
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

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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


