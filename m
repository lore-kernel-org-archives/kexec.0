Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AD5606A327
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EZpcyTFt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqwoHe2A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=F6T/jBa6wFXpCXhIKBJboexJkwl1GnrKL7ncNmzggLs=; b=EZpcyTFtaJELbD
	yQrfRdRw2EBvbZhqxkQrQgirISFQ9J8MCw9gRUcxfw1et1U3HQeqiJ5SNl4gy7EeNC8ZvqDUomIN0
	quJxnsOEAHsB+ruTTUVHMhLm6P/KzUdFTGV9gZ0WDoZKYmS2sLvk2VKGOBIJMNO6gZnDB92wAb7Q3
	vpowkw8xQnLLujF90RD2XLLgMuwNK6TwHrr6QC+g/mVBDCsjZfR5AqBzZK2Gd8SutVVtJOp8VNlj1
	yauSuaqdd1+R4fdAj3rw1jTYLynXlUN/7GvPrVCNMCRvwEJ8w6JMNKMJbp0W6NpnlpHfol8gXkdgC
	q9DPgZ5rdESOie2fUeyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xco0Y-00000005X93-3jSY;
	Sun, 13 Dec 2026 18:09:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzy-00000005W8e-2Noi;
	Sun, 13 Dec 2026 18:08:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D7714380A;
	Sun, 13 Dec 2026 18:08:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914141F0156C;
	Sun, 13 Dec 2026 18:08:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185318;
	bh=F6T/jBa6wFXpCXhIKBJboexJkwl1GnrKL7ncNmzggLs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bqwoHe2A+lKpW7qkvqHdlm0YJ0qWzSAVyBWzeDtX+/1gFusVWVSBoAZQ8u4vYrFrV
	 j9LAhQRLfJKwHYZ8sYRiB16ZNF11mR/2fnfpBdPvxO/1iSg3PtGtXLAKk/al+L+srI
	 T4ckJbD3cBQ9hutDIXaJt1FA5/7f4cY+NqVg44s1ZYzijM+2CAIJz+zHrND19ow9HS
	 TSO2bOAbH8CJ84kGVPNl4dU1VDYa+L10WrV0vhgo+MIeMXe6oujrAcKh/Qk2st2jlc
	 +aJm1O/bTt1UeXKGIz5+zrXRivLr1Mh2k9r3tczks8i9jF0L4cxnVfN1JbJW6zgVkB
	 fxx832+hsZRug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 17/18] selftests/liveupdate: pci: Test ARI Forwarding
 with pci=noari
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
In-Reply-To: <20261202003955.3607156-18-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-18-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527495.320979.7575670596735500825.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=690; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=qxpBpyCu6OFi4odTGoP9XI0LI7rbNZKsAQJRWH4jlHU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8Efee9lvXzn5ASK42FgmP8wrZGedsPdiiWN
 qf1Lb0WzVSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fBAAKCRC7dyhM23N6
 3jf1D/9oeMRAzfdpy+lPz2Vq9c4A1dNMoOPNFYtLLxmfjWMw72eZlQSaTixjQs5IjGf8iZaEJ7y
 wmtFHf0/SQXxf48NplsK8jdpN1U+2K6uPPubHm9Gm1D04hR3n5tvV9VDM/32sjmKH57BjgHRSh9
 hw4P2xVX4QUVoG/NyW51vtyf7TM4OFzBABHbb4LGn6gTSPTfDiTl0acKiG9buEHr6QB0xOLplhw
 6QvBAm107Fd7Cds5yKTtfjXV9xSrJY8A55Bb7PHmwGCvdZ2t4FBPC9UEGN8aZzGtIsSO7QtIk7y
 QrK4l+5a1fyDn1LhcROJpBvHfLG4r0eSGH7R00RMe571SgY3J7OF76JlDnhbVY/G3Gl2q++976q
 VuIThAXUtKdvWyXHk2mxdZV6XT+BMHiikzohOxhXG8QT1Tz4d9tHeBQNHqtvASZiAPPayGLQmmC
 ftbdYeNc4rR3SNRbmJKiUE7d4ZMmgBbjDbqaMRHB54R2Y/P4kox9pdsB2GniB0+j9xK5SKbzcpi
 inWglUzBIXWaqeosTGNr2530edKgu0Blf2m0bYkFQ8/vjujd63lJB8eYv3S/TIRgow77OapUosI
 dVRkGPB83nIzH/HQshR3bOBUEPQ7UD8W+0U7P14VskvFatQs/4pi6P+HzKWVgjKJOvcdS9HnyBX
 ka7zD0IGnTrHiXA==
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

On Wed, 02 Dec 2026 00:39:54 +0000, David Matlack <dmatlack@google.com> wrote:
> Add a PCI Live Update test that boots the first kernel with pci=noari,
> so that it leaves ARI Forwarding disabled on the root ports. IGB
> implements ARI, so the next kernel would normally enable ARI Forwarding
> on the root ports above the IGB endpoints, but it must leave it alone
> on the root port above the preserved endpoint.
> 
> Add a -x option to the test so that it can also check that the next
> kernel does enable ARI Forwarding on the root port above the control
> endpoint, i.e. that pci=noari took effect.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


