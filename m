Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D405606A32F
	for <kexec@archiver.kernel.org>; Sun, 20 Dec 2026 12:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IdSVsdpq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahF+OdIl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=; b=IdSVsdpqhZSQJf
	iuTvvQsk1FDu/uGewNiHrJr9d4vyYScpJ53ZGrHlpPhDMDsvbaghupot5EMmIsfAHfh7K8OBzGzxO
	ppTcA/8iM6KhawFuG9jNiTUaCvime1xxcls3cyuCsvdrfDh+MDKsQW78aZh5X6k/SfVSHu61iSe3l
	U267D4Vvl6KNsKpk26PyU4xChxMdk+vhXMJph9takVoRi1e2YgRSX2tbyyXJHxofc7ROVp7LxlGhr
	FKqkCBhquhODLtBtw7TNwZqwNdxX6UczOWTqdMUW2f402G2eI8LSySYs0/B16rOxY2Dc+/VYMrO5R
	CQJVhNI+l/R+M3pOUfHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfG9z-00000006Bir-3UF8;
	Sun, 20 Dec 2026 12:37:07 +0000
Received: from mail-vs1-xe29.google.com ([2607:f8b0:4864:20::e29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfG9x-00000006Bhy-3YRc
	for kexec@lists.infradead.org;
	Sun, 20 Dec 2026 12:37:07 +0000
Received: by mail-vs1-xe29.google.com with SMTP id ada2fe7eead31-7db2037c561so1747222137.0
        for <kexec@lists.infradead.org>; Sun, 20 Dec 2026 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770224; x=1798375024; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=;
        b=ahF+OdIl/hpBKmnH5c96Q0PM1xw2bi1M5wcNBOZGbAM79yEiAmwtHF3ob3JIvp9syK
         8Og3yFUW2dZZwEFVXxUnulxAZWF8vDbUAH7Us9VMMtd/i7vRURyZx98qlzyPaNaa01qr
         ydc1axhcUC8aiK8XpJ0xFUaUYKNHmIXBzSEX8FJQ9PGXSBbsQoXGLObiUCNu39KMpveN
         Cgy1MX5R0KAmoG+n/sYQJmHIfW09b6Nk3HpWb2aS4+o5YHJZTx5eQOl9syB1Wl77hYTu
         OcqdlzZYOyx4XUiLq2wovU3fCo5wNFu/7q3IHD6rAo6XQz4wGH/tW3qAkK1tgTYYfm3l
         sMWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770224; x=1798375024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eih78dxZyKpMPxcNzC0q7vRXsvY6Tr+wVz3eFYjzDIU=;
        b=QZMj9rknO4Q8FlHc1BdUOjeIFLCLcBWbJLLHxbDwWFv6REX7eABFCpDC+PlOrZsfJW
         kduBHslAxeICsyAQde5s8sZSgeyPgnsEXbWftkq1C897etH4Jf2yFENzxEjxqB6wCPCL
         EbCKB31KL4CDkKH76+RwoZcBwlEW4RE3A38NEsgyZpjSKe5D6HZgZnTjYfnNYRitwi7s
         Dy2k6PZMsOZCXgO69wSJL5ISfGASzt95p5l822M3Ah5fLy6ezsdVV8/Baf4c7tiUifI8
         KSNj4VpH83QpYHL0HZ4WZgSVosdyQYtrCUdtfIkA0OB0Z1QHo7l6gsqWVGWrlLpvlaaR
         a6PA==
X-Forwarded-Encrypted: i=1; AL+hErGdSOKtXILTniBaMHZgUz1ienzNbfqQz/L/IXDNo1feIO9i3OTReF3Jp2FxrbQJ6KlceIVc5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGOK+EbwpV6S5h55LM7exhh11my4n0iVI2wgy4Hhatu/V6+aCgA
	0nTHgQJcGy6SAho91VZ8Qq0VeJANCG6H8PHmCv5/5sI3cBYV/NIOlCwT
X-Gm-Gg: AZFdTZdkLq6HSekLO7i5jihy45zKH9f0E/Qa5ONr/xUPJ1uAM+Pd6ImGMV2McwYgd2k
	gmlJ0P8nbSjmDqFNkRXCbXKZwQADix3q0OXnpZ37PkcnTCv569rlmFFY7j+vOeg4t0CXe9vtkJ3
	6KeSPuXhKbKACaZJ0hFkLsB4uOTVlP8WNT2aJC1jFVugAfBo2BKm+g4NhVv+8xuc0AuOJGGTK0u
	q6EgUHKAhNgD8koXFABuQ6XTpnwWEnC4GgSp9JDM01dBIjYBB/5SfCrd9JItTPHD/rtyRuRcY8/
	wkogHYoKD12gkp5xV+wuWddapuZpjZVFJi8LfKOYaiEn7ze5YrHbwndp5Y6Q1cPupQ1if2yq3VQ
	i3IA8MeSKktUyCbuV0Oq/1iPzQ3J/Czh56U/ZLtdh7ow4Je1N5T7kwgDMjIzEaTNtqTX2hCh1H0
	Wr/MMLaiIZMQ7G+2n/npiQn5DQua545nqvEHDzDiMV4hfjYH6OSK5uG+SJsYVmV2ZxHvEZ96Sel
	ysinFYQbDuWBc6dRfFkqpsgE3syydv0b+2ROWM49jnyx9DDhWOWJ3bZ6sWJnbn+YdwOA2Jqp7kg
	lQ/YGR7xBH26rbxeXI2X92YQpKnnYWMPI8DN+NOa603x9J0vuf0GDJxiJQDRt1egNPYIfOMtnGn
	C9GWqqfK4R4hG4Sn9XNgLx+ZG6kKdvNOlj3AverAk15VMOoCdtbOpq8lqG7P5dYi350AGTc3sa/
	s9wfYKxXhB5aSyeZ4JVzWe9A==
X-Received: by 2002:a05:6102:510d:b0:7d0:6e40:f3e2 with SMTP id ada2fe7eead31-7dd9091cb78mr1161959137.28.1797770224409;
        Sun, 20 Dec 2026 04:37:04 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm1391167137.1.2026.12.20.04.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:37:04 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: bhe@redhat.com,
	rppt@kernel.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org
Cc: ruirui.yang@linux.dev,
	coxu@redhat.com,
	akpm@linux-foundation.org,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 2/2] crash_dump: do not unregister configfs subsystem on registration failure
Date: Sun, 20 Dec 2026 12:36:43 +0000
Message-ID: <20261220123643.5039-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220123643.5039-1-davemadmaxxx@gmail.com>
References: <20261220123643.5039-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_043705_925156_3C6BE709 
X-CRM114-Status: UNSURE (   9.12  )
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
 kernel/crash_dump_dm_crypt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/kernel/crash_dump_dm_crypt.c b/kernel/crash_dump_dm_crypt.c
index f8d3b50..138d4f8 100644
--- a/kernel/crash_dump_dm_crypt.c
+++ b/kernel/crash_dump_dm_crypt.c
@@ -475,15 +475,10 @@ static int __init configfs_dmcrypt_keys_init(void)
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
2.39.5


