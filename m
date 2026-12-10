Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA2A606A336
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 21:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pfQ/bXie;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vk3lGvih
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=; b=pfQ/bXieD+Gl896jWa72+WiyIq
	Za+p3+g3wkVQHcFmPZTce/KoMU8ewEd+3C+W87gpL+alBn9KdNp5GRu+dkyUTa4WhP4BW0x+wrL67
	2XzAYyNogKNDcgiQ+b3Orvre3C5TFB5NKnmW0mk6tnGbLxNy/QLEeNeas5/aeyxBe/kAmzr98IFV0
	9HAhsWPBjBamSyj3J7rn0ym1pHUeDm9aNf+EVcu9RNRYtKpSzhWDBfPwLcVqIEBRlC4htG9rjewuE
	FJLomUt36EB0QurPLr0QnkGvRDo+tTz7gx5YNRZ1zQiUHzy+08ZtNFRP7/Jo9cFzl181gBRat0m6Y
	EDPZ2pTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblvz-0000000GjWz-23JB;
	Thu, 10 Dec 2026 21:44:15 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblvw-0000000GjWL-0oTF
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 21:44:14 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so71109b3a.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 13:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796939051; x=1797543851; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=Vk3lGvihqfW+8JvgNM6X5DDfA1ELJ/WBXj17/yZT1fGwKPZ+qXNwYvoDRqKm6fbjFm
         s+7G+J5l43Npfn4vKJBO5JpSlnR3D4jHZPHP+e9ef2PY8ZoFjAdc3GoZ3OViCt9Z6hEx
         uMCFNk0JM/WDDg1muk8+3Vs/cYddXxUgeLdJObZa4rvk58AIICXspk+icVM1MPoPwX0G
         jZSgoQW0Ibtrcn+Uvw/MtNTP7T5UkM/OXOHNrbnkBNJQPTS57q3gk4xnFPG3YtG6+KB7
         WYLtPgNT2ENnJengixoELXxsVVdd6gvB1AXet3Lo+lM3i1scXWB8uQ/yigAU3nr+DWKw
         nj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939051; x=1797543851;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JUG3y74kjIdWWPQlaymhHkwpADI0eC292VFSmD8vFrU=;
        b=dbAXEc9aUpYv3jmR7iv1Xgr5Rhr3W3uujk8rFlrTKHG45I73nXUirEq1UelxQ9EqGn
         ggnFUGeSSOnNJNWH5LusE15A33MwJjD8wrl0iZ6CMEiS2ZrdKHnGb88LTgQ2aj2NSrP7
         1rnGx/Nj0hN/BvIFIu6g7UCZ6iXnYycC/tKsAvkLrMhEHa/ENelT5VDrfeU/X+W5QBR+
         +rHHhVkpKeYt9F15VPgS/k8Ftist1aIkQCusAWV+RLzQ3HMqGUID4li47d66H11SrfGj
         Vg+6YnaggjN5oiGxVE1rXdQjvwqdFEPB0ljVL7AaPS5qAmyE4OtyY33ZiYIryD2npK9E
         vyiw==
X-Forwarded-Encrypted: i=1; AL+hErHthTFIbTjbsokAYv7paRYlmTaDVf4GA/NaaxD+UbaZJPIE7IA4VGOXlCNK5y1x4l0EYI4jZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFFvbvfkUmiEYm0Wj4lEXDvHaLOEROWMCiL3eCkYKkTL8trE01S
	VxXj5OBbPNPkIX3W6Ft4Pl3UkTc5mcijrDZzeJDSCy6kA7BlrFaTgwxjAfYoDgRhHvc=
X-Gm-Gg: AZFdTZeJ9Ag1FUzQbPJBylIu4SWLWIseRfabTkuw3iOlfaagBKUpCTKBXvoJ0XRxHJl
	Y8lSVHeCWtJxQdTbjTJt3/AI0SWd8FWDHLx0Dr+3q3I2wwR5/zG5rhWUpoQZ9/a15sszZbrldJo
	u5tlPuMw9B7Q6dWVqHyg/G70VRZbT35QU2x3Y9FltDSpIHXZy76toEJx+EKqUuad7eNTPaNpgBg
	AJIOY8oJHUDW/V7ZrYQU3QjwcU/BpezzlXFEak5IaI/GDf9OjGT0albENEXQd3VKYefT3dZgy2L
	lt5I2I/XkM//foP4P1QdJ9eTW5bnkzsS3goZ3eyWVYijEISSdN9o4cwFF1tttdmCMB8fGgKPxlt
	LO5srmM2ym4EWbbOkF+fDtQXU0NzPdOyBq6HXUBFJi7mZu78Ec5ls9nc0RoLgscm3YTxNQXA+B1
	yt4hLVSVU/rvZOGdskuVZZZMn8KKQOoqwcrTiZG0ePgMpZk74uyA6OWfd2rB9VtBnFGtU0jR3Nw
	yA6VIEouOMJfxSLLGfVGImD6mzBEAe+hkljkt65HQ1QceQ7JQV8l4QTnv59YaufsR7v0AjzW+Gz
	qZqlYlI1Fa/a1QOHsUPbn3LqSw==
X-Received: by 2002:a05:6a00:23c7:b0:8a0:7c97:52a1 with SMTP id d2e1a72fcca58-8e7c5b3b496mr749244b3a.48.1796939050906;
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f24565f7sm197221b3a.35.2026.12.10.13.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:44:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
    Li Zhengyu <lizhengyu3@huawei.com>,
    Han Gao <gaohan@iscas.ac.cn>,
    Nathan Chancellor <nathan@kernel.org>,
    linux-riscv@lists.infradead.org,
    kexec@lists.infradead.org,
    llvm@lists.linux.dev,
    linux-kernel@vger.kernel.org
Subject: [PATCH] riscv/purgatory: move the stack to .bss to keep it aligned
X-Rvlab-Draft: True
Date: Thu, 10 Dec 2026 13:44:10 -0800
Message-ID: <7hh5gkn74l.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_134412_255688_A93EA4E1 
X-CRM114-Status: UNSURE (   8.08  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The purgatory stack lives in .text behind an ".align 4".  With linker
relaxation, that is only NOP padding plus an R_RISCV_ALIGN relocation,
which nothing resolves: purgatory.ro is linked with "ld -r", and
arch_kexec_apply_relocations_add() ignores R_RISCV_ALIGN.  So the
stack's alignment depends on the toolchain, and with clang 22 it ends
up 4 mod 8.

Every 8-byte stack access is then misaligned.  On SiFive U54 cores
each one traps to firmware for emulation, and the purgatory's sha256
check takes ~3.5 minutes instead of seconds, so kexec appears to hang
after "Bye...".

Move the stack to .bss, whose alignment the kexec loader honours.

Tested with kexec_file_load on HiFive Unleashed, VisionFive 2 and
SpacemiT K1/K3, built with GCC 14 and clang 22.

Fixes: 736e30af583f ("RISC-V: Add purgatory")
Cc: stable@vger.kernel.org
Signed-off-by: Kevin Hilman <khilman@baylibre.com>
---
Found while testing Han Gao's kexec_file series on a HiFive Unleashed:
https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn
This patch is independent of that series.
Found and fixed with the help of an AI coding assistant (Claude).

 arch/riscv/purgatory/entry.S | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/purgatory/entry.S b/arch/riscv/purgatory/entry.S
index c5db2f072c34..816d31079989 100644
--- a/arch/riscv/purgatory/entry.S
+++ b/arch/riscv/purgatory/entry.S
@@ -28,10 +28,11 @@ SYM_CODE_START(purgatory_start)
 	jr	a2
 SYM_CODE_END(purgatory_start)
 
-.align 4
-	.rept	256
-	.quad	0
-	.endr
+/* Not in .text: .align there relies on R_RISCV_ALIGN, never resolved here */
+.bss
+
+.balign 16
+	.skip	2048
 .Lstack:
 
 .data

base-commit: b06114f8e74680fa61f5f3fd403ab9f21c01e5f7
-- 
2.47.3


