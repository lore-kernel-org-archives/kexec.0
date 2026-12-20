Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A877F606A32F
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3EmLBQXN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvtCTYid
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=; b=3EmLBQXNXKOUab
	I09GyRyHT+OoTfI7RONYgpVY7OmDjfXOq14nhauA2aVboDAJZfa8dontiBni3y9H/37W4bJ7dZ2Sw
	AEUBu7TV01eOuZltXsq/qk05BZNl0260DJdyaGW5wyhflJYEWxPgVrkLVX+8bl2IvFJgPTXl4ld2M
	iR/vZ30ouyJr5m/ZceLay8GQi7JRQlgMh6Rpi+2b+KgielJ2ZycDTrUwZFxZm6eBTv/jQXc+fPm2G
	nOYIAEhHdOCK4xR2mZTLO3pnS98aHx0qQFoDnRC+FMRatmlOOIw3KeBVo90/UYEolAuNBar0uS+rQ
	unA6of/MSCHxfekfdHxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGTN-00000006Cak-1Mgb;
	Sun, 20 Dec 2026 12:57:09 +0000
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfGTK-00000006CZB-2INx
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:57:07 +0000
Received: by mail-vk1-xa33.google.com with SMTP id 71dfb90a1353d-5f1c957fc1eso1007149e0c.1
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 04:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771425; x=1798376225; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=;
        b=qvtCTYidDZ+5Rf1sEc+59jxMzT6vMvrlGoWBWbhGZfNkstApWmYbsRiRwIKcDlrUOq
         JR1nZS3uaqrOzPU6eCLu05+7lHsJnoJli3VULBfyGU02UsNXlZ3fLTJ91bIIn0QWdHyu
         wYBV929x9wh6IJyuOLewqwrgOKB4pxVMHrwKWQo8eRAs7WoHNqf+vzXyr3jqkerBLQoI
         PQoNphbQDY43RJh/Zc7wjKWd+PyOutf393+UNxy3xSpj1dzZ5xX3Y006EbVaB6vJCupd
         jqA1WaYgCGukPxg5eITasN/UDOw3ofhXqQyhpXflgP1q1fJUx32/EwqBo29pvzKf0XjT
         uEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771425; x=1798376225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QAFNvKWlWQ+LWbDsqOPgBeRCwebEtcJy0gMDn9GqvFw=;
        b=Db8iwxz86cif6UeoxppZT/ixyrf3B8kRVfUR2Ulk375EfIt8u3aynb5s2cuUuTwHP8
         4RvGHuwlYkUppn/7HDsYJuijVCk4iYm00EyTGkjQF89WvabBcRSC/Y8TNc8d+sgwkWYI
         X9K36QmdBOPrEfdGZAsKSVL01NXy0K/0vnE2cdAG7eXDxU/mqF7utS0fAUWWsaFwav52
         dSw4KqXOb+0LyUIbZs65aJAHO95WNfUQ7lJrc1yPmCT4+geqemrhJMUyx/ESnW0Wanka
         fOdGuKzF3ovg7K9e3RVDK4ZO/hOYi8famNnitGrJtMgL/lHl0c6BoLnX+bEM1whzZ9Ne
         aiDg==
X-Forwarded-Encrypted: i=1; AL+hErF+u3o41YJFdSaKKw9bRF9QerV7zsDcOFq1BaO6WSRY17OtXcP7P+fs+rXDqq+1VBkFDMppZQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHBMeZrorHm+5FxgT2lNtWBxnqkjttfQVTESZ0YFhTorwiYBS+/
	BO0+NQ3NNc3HpfWIAjjyWRAojf4Bw+XVlKqbCCnNvQOFOu8iv2gFkoiY
X-Gm-Gg: AZFdTZfv9pL22rMLn7MGg21b0uvGmO5rnC1tePMH+AfdxYlb+Eeo+sOXvVoJtQcHN+h
	teiJ19Z5nvqyBQ4Jv9DGv5SIfHyNChazQsb8sM8qEy7uSUWEsTix0K1n0WFl5k1P4yfXyloaH62
	yY5UnlbtgF3NRyhfXFOSi8nA9oZIDAW3iypskEJZtjhsZh6tY5wAmYvkXd3Lpn3oPAyIyD4phGg
	23b165s9BpJC6EpP9UHeJhWJ0pT+TjkOkAvS1dP/sQrklGkVIN7Y8VPTMQUPTneDCjmfg0uYxa2
	fW6YoUSaq8OBqKwE+MvKNQwhljn9NT/569nIllJqI/r6V6El+MRFpGCWbniJ41bVZtITbzxd2Sa
	+WCqqCV538teZ7hzAaDGk57F73+F61kNxc5PWd7cj0D4JpN8L/fJVszw21kKOcKXyOhCInP2aWx
	7lkRj6nN64eG9Mw55sGDu9oQ4DpRmRnPbDzv9n5zM2vIAxWYN12pIskc/eIdBsFEPqPU2fBGsSX
	I+ZNWIBoYfJ6yxKl7ijf0/rb4YieopHxza5iHehNn5GbMNZ8OxB7zanqrBdDUuhM1wMYv79KYnA
	AWgqPHmv5G10/retypmcmOWImfsChO2C+llYfRAkrQ7X8OFC72gs0D53KEAHZ4S8pu9IAa9ve5d
	RMXIM/wFmLQh/l0gjXvOiDw238l+Kc8e8nbhT6j7v2B+vC/izOgIN3NaDyzXXQRPS6adsC6nABA
	DAj0yPY+Uzpyo70kG1xlj98w==
X-Received: by 2002:a05:6122:d25:b0:5f0:460c:c4b4 with SMTP id 71dfb90a1353d-5f1d896391cmr987794e0c.15.1797771425428;
        Sun, 20 Dec 2026 04:57:05 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm1085512e0c.14.2026.12.20.04.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:57:05 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coiby.xu@gmail.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 2/2] crash_dump: do not unregister configfs subsystem on registration failure
Date: Sun, 20 Dec 2026 12:56:33 +0000
Message-ID: <20261220125633.6117-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220125633.6117-1-davemadmaxxx@gmail.com>
References: <20261220125633.6117-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_045706_603772_9D46EEF6 
X-CRM114-Status: UNSURE (   9.11  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In configfs_dmcrypt_keys_init(), if configfs_register_subsystem() fails,
the error path jumps to out_unregister and calls
configfs_unregister_subsystem() on a subsystem that was never registered.

Return the error directly when configfs_register_subsystem() fails and
drop the unused out_unregister label.

Fixes: 180cf31af7c3 ("crash_dump: make dm crypt keys persist for the kdump kernel")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- No changes (resent as part of v2 series).

Found by static analysis; compile-tested only.

 kernel/crash_dump_dm_crypt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -476,15 +476,10 @@ static int __init configfs_dmcrypt_keys_init(void)
 	if (ret) {
 		pr_err("Error %d while registering subsystem %s\n", ret,
 		       config_keys_subsys.su_group.cg_item.ci_namebuf);
-		goto out_unregister;
+		return ret;
 	}
 
 	return 0;
-
-out_unregister:
-	configfs_unregister_subsystem(&config_keys_subsys);
-
-	return ret;
 }
 
 module_init(configfs_dmcrypt_keys_init);
-- 
2.43.0

