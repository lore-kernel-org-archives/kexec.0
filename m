Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E74606A681
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TW+1Uk3q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c26VmDZI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aC4kiCWFPvt/EJG3vS1TLZCoczrJvzxVy/eq+9j2tcA=; b=TW+1Uk3qCq1GYb
	B20airU8ws+v+KMsz0vWgqOIzVUQ5RYlsNtCdl43Ei0/UG7Bug+gpL2WHtCn10Yr8rsQ1BRIMIj7C
	koYftJyX4xrcgTWABah/vUueSK3smczwEed4ksLXoToTlddoBh9qGJvQYbEj5yjyT9aShrcVigWi2
	AhEOYvnSc/1Ntu2IPlDeySU3PSR5Lqwk8cD8jXlxiIWuLBQGI6MM2Mbv227a5C432bar1r3+pDpB/
	K2wtnVYKm8aqE4jPin794tJtFr/nhzRlXCRAdLr+rAW5MBAURbv1qRpIALphCemxA1Okp2aDTXoDR
	uIfkVyJostldxHmsgrEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzY-00000005VdC-2z0U;
	Sun, 13 Dec 2026 18:08:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzW-00000005VcR-2beD;
	Sun, 13 Dec 2026 18:08:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A6D89611C7;
	Sun, 13 Dec 2026 18:08:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10C41F01562;
	Sun, 13 Dec 2026 18:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185289;
	bh=aC4kiCWFPvt/EJG3vS1TLZCoczrJvzxVy/eq+9j2tcA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c26VmDZI5nyazAIacBxJ0VrdpoYI34Psp0bpowyySevXtFys2SgM1WmCN0FabJRHX
	 CfXicjkV7BYsw/yXnYu8XBZRVgUzwGpZC0QDKHtu+VFpH4hCElmnR2Pz/P9ciawv7P
	 4rSIPEknMAlh+KDOAsREcoXmnwrSyAt0TlcRpM0zDqnxJYJ6e0PwUtqyaHIAKRjtrX
	 QY4POLBRHzB64KUGoQYHP5Ao/OpHYGpCQu+p0EeuCtc2cIP0/XnYo1FVBQHLIT6INk
	 P/26M4FdbpRhQXjZDq4Bz+Hq1HfrZqISFlylBNYsvKG0yEdjF3TAYsQ5FF1P3HD7cF
	 Jew6+mhbA87dw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-2-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527471.320979.2015667908123658547.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=312; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=h9cqNMGk+mcXep7MEvFuIPsXP8ryzsH57P7dK22js2g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt79QsJWIP9txQvxjFCRdMjXZm5uiJYCqRaWV
 qw4IF6g4eOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/QAKCRC7dyhM23N6
 3nRHEACQON3QEsF91XNeKSHHreo1fnIaD3d06lipqGgQAHJjKxuZauOSejZ+Xiq9rbh3lel4rYt
 pG1Rucm9epfel3t8KZeap4qmVXy1KvtWgD6J5yXe2FevqZYjGm67vse6wcQN7gGlTs68JVoFDvt
 0z6e39c50JD/dqXWbTLUEZcXR3OaLmWOnUDQL0Nqzln8le2c+Ftl3PbtnxE6R1cbfuihyzjzWhF
 hlxaGcRKWPmOBJMThxwLycYVfBzN6524GQUNNZGMy/oxpBE7kwSlStXMDt/Aondos+/SdtQjapL
 oJWG59QJcbrwBjYlGVmyDGh8UFxfUcIrA0veVVM/pHIA3MnaRBzU1pUbX/1pyEmtzUhgzjWHJv9
 1oN1Gjqt6oi24azIoJiio0q1lTK+efKAzE4rxKf4PKU4FmSOaJqiegWyX1EjoGzvUkKAT6MP7OY
 1Y95gnM4XfbUlbYHQyquP1C9cSOSSKpEvMjn6fBgVbaFoobUW3PKtvjaPaLsb+o66z39gpaz9/0
 DLW+lZmeAs7VtORNzwOrot/N9TdxzZvR1YrVe1zMsy6T+fFUHXBzLXPRnPH3gUalhjpTR10Qx2V
 RSrAWaaaa9Z2xL0vhNCCQpv8z8lWZsyik6EKoOKcFiRHNCURqXDQDeg6hjMXiJzXEkZU7r7jzkN
 29jHPdQDw5NeXwg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:38 +0000, David Matlack <dmatlack@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


