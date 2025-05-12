---
date: "2025-01-31T04:10:49+01:00"
draft: false
toc: false
title: "Download Debian"
description: "Download an Debian image for installation, live booting/testing or cloud usage"
layout: download-home
---

<section class="deb-distrib">
    <h1>Download <span style="color: #d31156;">Debian Bookworm</span></h1>
    <div class="deb-distrib__cards !gap-[60px]">
		{{< download/distrib-card 
			link="debian-installation-images" 
			bg="#f2d9e3" 
			icon="ti-harddrive"
			icon-fill="#d9534f"
			header="Installation Images" 
			info="Bootable images for installing the Debian operating system. They offer a user-friendly installation experience, accommodating a wide range of hardware configurations."
			positives="Supports various hardware and architectures, including Intel/AMD 64-bit, ARMv7+, mips64el, ppc64el and riscv64. | Customize the installation to your needs with package selection and partitioning."
			negatives="" 
		>}}
		{{< download/distrib-card 
			link="debian-live" 
			bg="#f2e8d9"
			icon="ti-desktop" 
			icon-fill="#d9a89a"
			header="Debian Live" 
			info="Try out Debian by booting a live system from a USB flash drive or also by CD and DVD without installing any files to your device."
			positives="Comes with several choice of desktop environments (GNOME, KDE, Cinnamon, Xfce). | Includes the end user friendly Calamares installer. | Great for testing and troubleshooting."
			negatives="Only available for Intel/AMD 64-bit!"
		>}}
		{{< download/distrib-card 
			link="debian-cloud-images" 
			bg="#cddbee"
			icon="ti-cloud" 
			icon-fill="#5a6b82"
			header="Cloud Images" 
			info="Dedicated images for cloud environments, providing a seamless experience on various cloud platforms."
			positives="Pre-configured for cloud platforms. | Quick deployment and scaling. | Secure and efficient."
			negatives="" 
		>}}
</div>
</section>
<div class="downloads">
	<section id="debian-installation-images" class="download-section">
		<div>
			<h1><i style="color: #d9534f" class="ti-harddrive"></i> Installation Images</h1>
			<p class="download-desc">Bootable images providing a user-friendly installation experience that accommodates a wide range of hardware configurations. They support various hardware architectures, including x86 and ARM. See <a class="text-gray-500 text-[14px]" href="{{< baseurl >}}download/alt/#installer-images"
          ><code> https://debian.org/download/alt/#installer-images</code></a
        > for more download options </p>
			<hr></hr>
			<a><h2 class="header-link">Debian 12, Stable Release<i class="ti-link"></i></h2></a>
			<ul class="downloads-tabs install-tabs">
				<li class="download-tab install-tab">
					<a class="" href="#amd64"><strong>AMD64</strong></a>
				</li>
				<li class="download-tab install-tab">
					<a class="" href="#arm64"><strong>ARM64</strong></a>
				</li>
			</ul>
			<div class="tab-content other-arches">
				<div class="tab-pane install-pane active" id="amd64">
					<h3 class="deb-font-normal">amd64 - x86_64</h3>
					<div class="doc-log"><a ><strong>📖 Installation Manual</strong></a><a><strong>📄 Release Notes</strong></a></div>
					<div class="download-cards">
						<div class="download-card">
							<a class="iso-url" href="{{< download/iso-url/iso-cd-url arch="amd64" release="stable" >}}"><h4>Network Installer (Packages are downloaded during installation)</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
								<a href="{{< download/bt-url/bt-cd-url arch="amd64" release="stable" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown id="mirrors__amd64__netinst" >}}
							</div>
						</div>
						<div class="download-card">
							<a href="{{< download/iso-url/iso-dvd-url arch="amd64" release="stable" >}}"><h4>Complete Offline Installation</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
								<a href="{{< download/bt-url/bt-dvd-url arch="amd64" release="stable" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
					</div>
				</div>
				<div class="tab-pane install-pane active" id="arm64">
					<h3 class="deb-font-normal">arm64</h3>
					<div class="doc-log"><a ><strong>📖 Installation Manual</strong></a><a><strong>📄 Release Notes</strong></a></div>
					<div class="download-cards">
						<div class="download-card">
							<a href="{{< download/iso-url/iso-cd-url arch="arm64" release="stable" >}}" ><h4>Network Installer (Packages are downloaded during installation)</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="632M"><i class="ti-download"></i></a>
								<a href="{{< download/bt-url/bt-cd-url arch="arm64" release="stable" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
						<div class="download-card">
							<a href="{{< download/iso-url/iso-dvd-url arch="arm64" release="stable" >}}"><h4>Complete Offline Installation</h4></a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.7G"><i class="ti-download"></i></a>
								<a href="{{< download/bt-url/bt-dvd-url arch="arm64" release="stable" >}}">torrent</a>
								{{< download/cdimage_mirrors_dropdown >}}
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
    </section>
	<hr></hr>
	<section id="debian-live" class="download-section">
		<div>
			<h1><i style="color: #d9a89a" class="ti-desktop"></i> Debian Live</h1>
			<p class="download-desc">A live install image contains a Debian system that can boot without modifying any files on the hard drive and also allows installation of Debian from the contents of the image. The live images contain the end-user-friendly <a href="https://calamares.io/">Calamares Installer</a>, a distribution-independent installer framework. This installation is currently only available for 64bit PC (amd64)</p>
			<hr></hr>
			<div class="flex flex-wrap release-tabs gap-3 w-[100%] py-[2em]">
				<div class="release-tab flex-1 bg-[#eaeaea] p-[15px]">
					<h2 class="!text-[25px] !text-[#36b] deb-font-normal !text-start">Debian 12, stable release</h2>
					<div class="mt-3 list-group">
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Gnome live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="gnome">}}">Live Gnome</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.2G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Xfce live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="xfce">}}">Live Xfce</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.0G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download KDE Live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-url flavor="kde">}}">Live KDE</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.3G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check other live ISO flavors" href="https://cdimage.debian.org/debian-cd/current-live/amd64/iso-hybrid">Other live ISO</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check live torrent flavors" href="https://cdimage.debian.org/debian-cd/current-live/amd64/bt-hybrid/">Live torrents</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
					</div>
				</div>
				<div class="release-tab flex-1 bg-[#eaeaea] p-[15px]">
					<h2 class="!text-[25px] !text-[#36b] deb-font-normal !text-start">Debian 12, testing release</h2>
					<div class="mt-3 list-group">
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Gnome live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="gnome">}}">Live Gnome</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.7G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download Xfce live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="xfce">}}">Live Xfce</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.5G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Download KDE Live ISO for 64-bit Intel and AMD PC" href="{{< download/live-iso-testing-url flavor="kde">}}">Live KDE</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size" data-size="3.9G">
									<i class="ti-download"></i>
								</a>
							</div>
						</div>
						<div class="list-group-item">
							<a class="text-[#040404] overlay-url" title="Check other live ISO flavors" href="https://cdimage.debian.org/cdimage/weekly-live-builds/amd64/iso-hybrid/">Other live ISO</a>
							<div class="ml-auto">
								<a class="text-[#54313d] z-0 live-size !text-end">
									<i class="ti-link"></i>
								</a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
	<hr></hr>
	<section id="debian-cloud-images" class="download-section">
		<div>
			<h1><i style="color: #5a6b82" class="ti-cloud"></i>Cloud Images</h1>
			<p class="download-desc">Download Debian <strong>stable</strong> images for <strong>amd64</strong>, <strong>arm64</strong> and <strong>powerPc</strong> cloud operators</p>
			<ul class="!mt-[80px] downloads-tabs cloud-tabs">
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-amd64"><strong>AMD64</strong></a>
				</li>
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-arm64"><strong>ARM64</strong></a>
				</li>
				<li class="download-tab cloud-tab">
					<a class="" href="#cloud-powerpc"><strong>PowerPc</strong></a>
				</li>
			</ul>
			<div class="tab-content">
				<div class="cloud-pane tab-pane active" id="cloud-amd64">
					<h3 class="deb-font-normal">amd64 - x86_64</h3>
					<div class="download-cards">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="amd64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="425M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="amd64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="amd64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="397M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="amd64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
				<div class="cloud-pane tab-pane active" id="cloud-arm64">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">arm64</h3>
					<div class="download-cards my-[60px]">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="arm64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="410M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="arm64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="arm64" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="386M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="arm64" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
				<div class="cloud-pane tab-pane active" id="cloud-powerpc">
					<h3 class="mt-[40px] mb-[10px] text-[21px] text-[#36b] deb-font-normal">64-bit Little Endian PowerPC </h3>
					<div class="download-cards my-[60px]">
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="ppc64el" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="386M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-openstack-url arch="ppc64el" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>OpenStack</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card !mb-0 !rounded-b-none">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="ppc64el" format="qcow2" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU Virtual Machine</span>
									<span class="dl-format text-gray-500">qcow2</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="347M"><i class="ti-download"></i></a>
							</div>
						</div>
						<div class="download-card">
							<a class="iso-url" href="{{< download/cloud-qemu-url arch="ppc64el" format="raw" >}}">
								<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
									<span class="font-semibold">Debian Bookworm</span>
									<span>QEMU VIrtual Machine</span>
									<span class="dl-format text-gray-500">raw</span>
								</p>
							</a>
							<div class="download-card__downloads">
								<a class="download-card__download-btn" data-size="3.0G"><i class="ti-download"></i></a>
							</div>
						</div>
					</div>
				</div>
				<hr></hr>
				<div class="download-cards my-[60px]">
					<div class="download-card !mb-0 !rounded-b-none">
						<a class="iso-url" href="https://wiki.debian.org/Cloud/AmazonEC2Image/">
							<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
								<span class="font-semibold">Debian Bookworm</span>
								<span>Amazon EC2</span>
								<span class="dl-format text-gray-500">Amazon Machine Images</span>
							</p>
						</a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size=""><i class="ti-link"></i></a>
						</div>
					</div>
					<div class="download-card">
						<a class="iso-url" href="https://aws.amazon.com/marketplace/seller-profile?id=4d4d4e5f-c474-49f2-8b18-94de9d43e2c0">
							<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
								<span class="font-semibold">Debian Bookworm</span>
								<span>Amazon EC2</span>
								<span class="dl-format text-gray-500">AWS Marketplace</span>
							</p>
						</a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size=""><i class="ti-link"></i></a>
						</div>
					</div>
					<div class="download-card !mb-0 !rounded-b-none">
						<a class="iso-url" href="https://azuremarketplace.microsoft.com/en-us/marketplace/apps/debian.debian-12?tab=PlansAndPrice">
							<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
								<span class="font-semibold">Debian Bookworm</span>
								<span>Microsoft Azure</span>
								<span class="dl-format text-gray-500">Azure Market Place</span>
							</p>
						</a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size=""><i class="ti-link"></i></a>
						</div>
					</div>
					<div class="download-card">
						<a class="iso-url" href="https://azuremarketplace.microsoft.com/en-us/marketplace/apps/debian.debian-11?tab=PlansAndPrice">
							<p class="flex flex-wrap gap-x-5 text-[18px] text-[#040404] leading-[50px]">
								<span class="font-semibold">Debian Bullseye</span>
								<span>Microsoft Azure</span>
								<span class="dl-format text-gray-500">Azure Marketplace</span>
							</p>
						</a>
						<div class="download-card__downloads">
							<a class="download-card__download-btn" data-size=""><i class="ti-link"></i></a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>
</div>
