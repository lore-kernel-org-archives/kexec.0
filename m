Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CDA606A686
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vtaboh/E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMrOWkW2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Btq743UWFTGkoQImqdCm+z4e4FbtwEbQPAvrCdZ+5Vw=; b=vtaboh/EiKExEF
	fVfucFXchQP1L/563jCSSYPJQsLlGAodlBWCj2i03wje8CeH0oqklCUACNBfkIclO1x1WgEESYWys
	d0KlrzNfGuDdCED75OoSyxT0Q1GzRj8EAM20k5oy11xJMs2u1RIOWyA/R7XILPGxyJSDQ90OoEE3C
	gHTkUipE5rtNI5c6UgoXrYBYzoD8ssi0YJw6XAdLcscmEsEJ+9vf4GP4kzO+/svdurP1j7DQpZBAH
	YrXINs7ARGh7ccjuAtySE+m6Hhk21kf5Pj9HdnqqdJ05CWhdT6rji4YmT5QN6yDtV+wCzXcnQS7sk
	ImJv8ssExUKRpLugx47Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzc-00000005VfH-01Cg;
	Sun, 13 Dec 2026 18:08:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzX-00000005Vch-3sZ1;
	Sun, 13 Dec 2026 18:08:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B1636151D;
	Sun, 13 Dec 2026 18:08:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A151F0156B;
	Sun, 13 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185291;
	bh=Btq743UWFTGkoQImqdCm+z4e4FbtwEbQPAvrCdZ+5Vw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GMrOWkW2yogyzbGdkOqrAl6I1dNHRXoroLlVwKEwZFVeqL0SzdxwuGBTmD/h1rbgC
	 cXYc56oJBpA9lSFKHk1ZbhegJRXp+d44VyrRnDlmId40b5EKh58HC5MF3tIRgvDydO
	 4lfo8PMdJRHpp4TdJIIFlYPfsbd/LTMwPQb3RhHEpP18jKRbhaKNC6PSiP7cy8G19d
	 41PJLMND4ORIGavUusKVq0F0dyoo5kJ/hPg3a7eAgOoRPAWe1Vhfm43W28R81y6ZX2
	 mJVlB3uyh7WEFyfgERBJb43tq9QMegw8T214ogR7Dr/5l2s4vP2AiugZDTkogJNJ+V
	 AVa39QUFNAkXg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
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
In-Reply-To: <20261202003955.3607156-3-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-3-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527472.320979.12527136119136082689.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=455; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=P+Za6Q94nlFCecDPXWaFQB3DP0K3CpxGzLlWGypsOWI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7+ph3lg+zxtWA41CRvs6JKo9PDg24kPQxJO
 QBCp8xSBjiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/gAKCRC7dyhM23N6
 3idFD/9R22O0ENFAuxfPbMam66rUXz9AnN3mQ1tmek4/XpbJxY/33UcB4GNu0nZhztIQ5GlTL/I
 m9sovPUudQh9JxHLaNcF3VVP/ujbpvwnYfFed1J68gk7YNhB4UFyevCUa+tf/gw4DlfGSGyeEIf
 bcbn/OVfBVCciBWVa/c/fwu3Wvrwjt9jSKRMs8c/4UccHyvO1hPYNSiR+Awj60TvSlBrw8La1Aj
 eDtmdCash5z7uxv3o88MDTXGyoP/b9VEuKY/T6WJrseYbUpYAOnSMeQM2dsG6EPxKM9fxyuNmEE
 3AXAoxIMqyx3XrLx/VVz32DORGdYjVOZ/cjcLECYfm4VxQ8UmEnSaEQI6++l8dKMbPsRGsxSw2s
 uHG0+D1h7aFbGMFhLGdgdbJk9MrZW6+cC1v4ZWUy2skyZgDOSElwv3vz6YX410db81EggghqnAn
 HMyK/sth4YVkvQYg/QdVtLDJW+eSU3Cmpz2vugTm6OPHyYOdibDoQI3EHn5HReVD2AP5ztVCi2o
 o/TFS1qjCHbnH5Rsnc4fMcIIG6vVrU0QmoYdQE/LpQLbRc8wT374uo+aO+G/q33IKIiqwJuIaDD
 hVjCg3FIMyf+VRJ/fFo2fgIyzXyfBHgEqp6FHrYYGyB6LLhWBhB1PknQyVf8WQVXosehCV3NsML
 n72AniH/x4XRY6w==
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

On Wed, 02 Dec 2026 00:39:39 +0000, David Matlack <dmatlack@google.com> wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


