Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F970606A31D
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbCdWoWO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWZTE/UU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+pYdEmJdDMqPl3yC5X0N4RxNJ3ZmwZiPOaA9ZPCEP4c=; b=cbCdWoWO2r00Ar
	n94JLdscO+fOY8pNSYYwRqyQVMOaxMv+sK/3qQU8EWuU0y/N4z/qPMhdtSGcD1q68AXlTLmCd2hf/
	CmysrMiDh0Y/lMczc3aDWqDVjfqYm1VqCCBQgaf2K/rIigMwzmmCoCeeA3hKzBXZqHLu5V+7Q+BxJ
	GWnwpJGLYja7TgMWS8T5B5x4NyZQ+wRct46WlWqRM5QjandeJ3DJfQ++2b3MAWStP5EFgKkqLRQG1
	43sPNLBP+I8A4DSW3S+cQo34wErMUUnqVAJyCZyKI13OIipy64v8cPOwAwO45IdrasAb26g381mbc
	M/5RfYLwAJQrcUSFbtMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0O-00000005WpP-0SwV;
	Sun, 13 Dec 2026 18:09:04 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzo-00000005Vuf-0yiG;
	Sun, 13 Dec 2026 18:08:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 87FDC61F13;
	Sun, 13 Dec 2026 18:08:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CEB1F00936;
	Sun, 13 Dec 2026 18:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185307;
	bh=+pYdEmJdDMqPl3yC5X0N4RxNJ3ZmwZiPOaA9ZPCEP4c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cWZTE/UUdvWIHntMO7KuDHREGv6UlwSVq1cJ/1Bo1zWb4kruIhpv/FrkhP2tPmhyX
	 o8Qrx2cMpqO7A93N9cOD/2dB3eJ0SjsjpCebN0E/n0E/GiCgtsPaAt4lsV5QSesjix
	 I+4jXgRbVorJkjb3p3aSViaTNosQtlM52PTjftkd+yr5JxjE4m2AnA6U9Z/ClAshKr
	 LFDOIvwE/wvHWbWN3WzJF/IyskRQwYYn1Gzl8kFqCan2l3NeCptrXSy7mLlt/MwDjP
	 gzH6eqv6JhRW2LBxtp6C6DVK8e5CFWHJqLnXr5nipp88vTNsh5cIdt5QU8eg/e0Vvy
	 BvRX3AGSY483g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a root port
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
In-Reply-To: <20261202003955.3607156-12-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-12-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527479.320979.17443225096464200705.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=596; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=rZ2XCrz10zdGfx5P/6DBNYaE/UIMXk/yKwUeJt+QqNk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8C0oWY826Iih1WNAZweOCxSgG6eK5EzeDVo
 YZV6NZrB0iJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAgAKCRC7dyhM23N6
 3i4lEACeQQRAcv/tWG1ALmxk4WRIPO5b7b9T7hemGnzRAGF8KPBwEyaV9StU0YzYWREwdfWKTf1
 icpVz7KM6rhQWgWRcIW+bag5eVhu/SnrjnnyynWTyAbIWOIQkI8C0u22KCNqtgKY89Yr0lUIca5
 jjEGA6D3G+yURwSnY0iWsL+zOL69lN5Zl5ERSvQm8O89if4UmNBYchMuTAe/Zmeh+/jYa34TCec
 K8OYfLRThs5VAPkDIDJGLFAlTEj62P/PxLty98MBAj/64V3ruAe5qxvdmI9qcIdQv8dCotV++x7
 yf2NdBmIudI1awNibqZHxu5turgE6q9la2sYC37W7CsVeGPALrsSS7P6GduYINiJ+U1DNakHmXF
 zFGEvP1P0wjPyozqg4G2XhltbTJ8TEfpX5XbHn8Mr8QwJTNofsaGZP0LoiGymuPCUoxHPU4UNwV
 fbg2Jts9zgOWvfvOw6QfF1ZVsWz4voOcKXf93iSXGnBnVZY+/+aRp4c5tqgEIkA7Cth+eT4/F7l
 +hPRImMDSQp7xPZcDnkG0mxCJ8K1S5RVkefsYDcjcE31g/P4IdyLC5htWt1s10bkvGKfrgeqHR9
 kLLRpKUHYbeW9TMZzc8RMkc0VoLxN5IIsejeWNmF1R3zCdycqFbHju0gnAJplgFT6uYM/LhebvV
 ICLqU3ZkNy4v6mw==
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

On Wed, 02 Dec 2026 00:39:48 +0000, David Matlack <dmatlack@google.com> wrote:
> Add the first PCI Live Update selftest, which preserves a PCI device
> across a Live Update in a QEMU VM and checks that the PCI core keeps
> it, and the bridges above it, running.
> 
> The test builds a topology with two root ports and an IGB endpoint below
> each. It preserves one endpoint with the test driver, and binds the
> other (the control) to the test driver without preserving it. The next
> kernel then checks that:
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


